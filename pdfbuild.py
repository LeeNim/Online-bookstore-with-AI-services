import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns
from reportlab.lib.pagesizes import letter
from reportlab.lib import colors
from reportlab.lib.styles import getSampleStyleSheet, ParagraphStyle
from reportlab.platypus import SimpleDocTemplate, Paragraph, Spacer, Image
from sqlalchemy.orm import Session, aliased
from models import POrder, POrder_De  # Import các model cần thiết

# Save plots to image files
def save_plot_to_file(plot_func, filename, input):
    plot_func(input)
    plt.savefig(filename)
    plt.close()

# Plot Total Spending by Customer
def plot_total_spending(customer_spending):
    plt.figure(figsize=(10, 6))
    sns.barplot(x='total_cost', y='cusname', data=customer_spending, palette='Blues_d')
    plt.title('Total Spending by Customers')
    plt.xlabel('Total Spending ($)')
    plt.ylabel('Customer')
    plt.savefig("total_spending.png")
    plt.close()

# Plot Total Quantity Ordered by Customer
def plot_total_quantity(customer_quantity):
    plt.figure(figsize=(10, 6))
    sns.barplot(x='quantity', y='cusname', data=customer_quantity, palette='Oranges_d')
    plt.title('Total Quantity Ordered by Customers')
    plt.xlabel('Quantity Ordered')
    plt.ylabel('Customer')
    plt.savefig("total_quantity.png")
    plt.close()

# Plot Most Popular Products by Quantity
def plot_popular_products(popular_products):
    plt.figure(figsize=(10, 6))
    sns.barplot(x='quantity', y='isbn', data=popular_products, palette='Greens_d')
    plt.title('Most Popular Products by Quantity')
    plt.xlabel('Quantity Ordered')
    plt.ylabel('ISBN')
    plt.savefig("popular_products.png")
    plt.close()

# Plot Sales by Month
def plot_sales_by_month(sales_by_month):
    plt.figure(figsize=(10, 6))
    sales_by_month['month'] = sales_by_month['month'].astype(str)  # Convert month to string
    sns.lineplot(x='month', y='total_cost', data=sales_by_month, marker='o', color='purple')
    plt.title('Sales by Month')
    plt.xlabel('Month')
    plt.ylabel('Total Sales ($)')
    plt.savefig("sales_by_month.png")
    plt.close()


# Create the PDF Report
def create_pdf_report(customer_spending, customer_quantity, popular_products, sales_by_month):
    # Create a PDF document
    pdf_filename = "bookstore_report.pdf"
    document = SimpleDocTemplate(pdf_filename, pagesize=letter)
    
    # Add styles
    styles = getSampleStyleSheet()
    title_style = styles['Title']
    normal_style = styles['Normal']
    heading_style = styles['Heading2']
    
    # Story list
    story = []
    
    # Title
    story.append(Paragraph("Bookstore Data Analysis Report", title_style))
    story.append(Spacer(1, 12))

    # Total Spending Plot
    plot_total_spending(customer_spending)
    story.append(Paragraph("Total Spending by Customers", heading_style))
    story.append(Spacer(1, 6))
    story.append(Image("total_spending.png", width=400, height=250))
    story.append(Spacer(1, 12))

    # Total Quantity Ordered Plot
    plot_total_quantity(customer_quantity)
    story.append(Paragraph("Total Quantity Ordered by Customers", heading_style))
    story.append(Spacer(1, 6))
    story.append(Image("total_quantity.png", width=400, height=250))
    story.append(Spacer(1, 12))

    # Most Popular Products Plot
    plot_popular_products(popular_products)
    story.append(Paragraph("Most Popular Products by Quantity", heading_style))
    story.append(Spacer(1, 6))
    story.append(Image("popular_products.png", width=400, height=250))
    story.append(Spacer(1, 12))

    # Sales by Month Plot
    plot_sales_by_month(sales_by_month)
    story.append(Paragraph("Sales by Month", heading_style))
    story.append(Spacer(1, 6))
    story.append(Image("sales_by_month.png", width=400, height=250))
    story.append(Spacer(1, 12))

    # Save the PDF
    document.build(story)
    print(f"PDF report saved as {pdf_filename}")
    
    return pdf_filename
    
def call(data):
    data = pd.DataFrame(data)

    # Load the data into a pandas DataFrame
    df = pd.DataFrame(data)

    # Check data types and inspect the first few rows
    print("Data Types:\n", df.dtypes)
    print("\nFirst few rows:\n", df.head())

    # Convert 'price' and 'quantity' to numeric (if necessary)
    df['price'] = pd.to_numeric(df['price'], errors='coerce')
    df['quantity'] = pd.to_numeric(df['quantity'], errors='coerce')

    # Add a new column for total cost per order (price * quantity)
    df['total_cost'] = df['price'] * df['quantity']

    # Check if there are any NaN values in the important columns
    print("\nMissing values:\n", df[['price', 'quantity', 'total_cost']].isnull().sum())

    # 1. Total spending by each customer
    customer_spending = df.groupby('cusname')['total_cost'].sum().reset_index()
    customer_spending = customer_spending.sort_values(by='total_cost', ascending=False)

    # 2. Total quantity ordered by each customer
    customer_quantity = df.groupby('cusname')['quantity'].sum().reset_index()
    customer_quantity = customer_quantity.sort_values(by='quantity', ascending=False)

    # 3. Most popular products (by quantity)
    popular_products = df.groupby('isbn')['quantity'].sum().reset_index()
    popular_products = popular_products.sort_values(by='quantity', ascending=False)

    # 4. Sales by date (monthly report)
    df['datepo'] = pd.to_datetime(df['datepo'])
    df['month'] = df['datepo'].dt.to_period('M')

    # Ensure 'month' is of type period, and 'total_cost' is numeric

    sales_by_month = df.groupby('month')['total_cost'].sum().reset_index()
    sales_by_month['month'] = sales_by_month['month'].astype(str)
    sales_by_month['total_cost'] = pd.to_numeric(sales_by_month['total_cost'], errors='coerce')

    # Check for any NaN values in 'sales_by_month'
    sales_by_month = sales_by_month.dropna(subset=['total_cost'])
    
    name = create_pdf_report(customer_spending, customer_quantity, popular_products, sales_by_month)
    
    return name

def pojson(db: Session, id: str = None):
    pos_alias = aliased(POrder)

    if id:  # Filter theo ID
        query = (
            db.query(
                POrder_De.isbn, 
                POrder_De.price, 
                POrder_De.quantity, 
                pos_alias.cusid, 
                pos_alias.cusname, 
                pos_alias.datepo
            )
            .join(pos_alias, pos_alias.poid == POrder_De.poid, isouter=True)
            .filter(pos_alias.poid.ilike(f"%{id}%"))
        )
    else:  # Truy vấn toàn bộ
        query = (
            db.query(
                POrder_De.isbn, 
                POrder_De.price, 
                POrder_De.quantity, 
                pos_alias.cusid, 
                pos_alias.cusname, 
                pos_alias.datepo
            )
            .join(pos_alias, pos_alias.poid == POrder_De.poid, isouter=True)
        )

    results = query.all()
    keys = ['isbn', 'price', 'quantity', 'cusid', 'cusname', 'datepo']
    podes_res = [dict(zip(keys, row)) for row in results]
    return podes_res
