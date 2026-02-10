from fastapi import FastAPI, HTTPException, Depends, status
from models import Users, Book, Authors, Cart, CartAdd, Cart_De, Genres,  Keywords, POrder, POrder_De, Publishers, Warehouses, Warehouse_Items, UserDat, QueryRequest, PODat
import models
from typing import List, Annotated
from sqlalchemy.orm import Session, aliased
from database import engine, Sessionlocal
from passlib.context import CryptContext
from fastapi.security import OAuth2PasswordBearer, OAuth2PasswordRequestForm
from fastapi.encoders import jsonable_encoder
from fastapi.responses import FileResponse
import json
from sqlalchemy import select, union_all, String
from datetime import datetime
from pdfbuild import call, pojson
import bot
import pandas as pd
from sentence_transformers import SentenceTransformer
import chromadb
from suggest import isbnlist, recommend_keywords
 
app = FastAPI()
# Constants for JWT
SECRET_KEY = "123"
ALGORITHM = "HS256"
ACCESS_TOKEN_EXPIRE_MINUTES = 30

models.Base.metadata.create_all(bind=engine)

def get_db():
    db = Sessionlocal()
    print(type(db))
    try:
        yield db
    finally:
        db.close()

db_dependancy = Annotated[Session, Depends(get_db)]
print(db_dependancy)

# check db connect
@app.get("/")
def read_root(db: db_dependancy):
    return db.query(Users).all()

@app.get("/u/", status_code= status.HTTP_200_OK)
async def user(db: db_dependancy):
    return db.query(Users).all()

# Password hashing setup using passlib
pwd_context = CryptContext(schemes=["bcrypt"], deprecated="auto")

# Helper functions
def verify_password(plain_password, hashed_password):
    return pwd_context.verify(plain_password, hashed_password)

def get_password_hash(password):
    return pwd_context.hash(password)

def get_user(db: db_dependancy, email: str):
    user_query = db.query(Users).filter(Users.email == email).first()
    if user_query:
        print(user_query)
        return user_query
    return False

def authenticate_user(db:db_dependancy, email: str, password: str):
    user = get_user(db, email)
    if not user:
        return False
    if not verify_password(password,user.pwd):
        return False
    return user

def add_cart(db: db_dependancy, email: str):
    results = db.query(Users.cusid).filter(Users.email == email).all()
    cusid = [row[0] for row in results]
    newcart = Cart(
            cusid = cusid[0]
        )
    db.add(newcart)
    db.commit()
    db.refresh(newcart)
    
    return newcart
client = chromadb.Client()
collection = client.get_or_create_collection(name="bookstore")

embedding_model = SentenceTransformer('all-MiniLM-L6-v2')

# documents = data.apply(
#     lambda row: {
#         "id": row['isbn'],  # Use ISBN as the unique identifier
#         "text": f"Title: {row['title']}, Author: {row['author']}, Genre: {row['genre']}, "
#                 f"Publisher: {row['publisher']}, Year: {row['pubyear']}, Price: ${row['price']:.2f}, "
#                 f"Description: {row['des']}"
#     },
#     axis=1
# ).tolist()

# for doc in documents:
#     embedding = embedding_model.encode(doc['text']).tolist()
#     collection.add(
#         ids=[str(doc['id'])],
#         documents=[doc['text']],
#         metadatas=[{"id": doc['id']}],
#         embeddings=[embedding]
#     )

def retrieve_relevant_docs(query):
    query_embedding = embedding_model.encode(query).tolist()
    results = collection.query(query_embeddings=[query_embedding], n_results=3)
    return "\n".join(results['documents'][0])

# Client
@app.get("/u/me")
async def read_users_me(db: db_dependancy, email: str):
    return db.query(Users).filter(Users.email == email).all()

@app.post("/u/su")
async def signup(db:db_dependancy, user: UserDat):
    # Check if the user already exists
    if db.query(Users).filter(Users.email == user.email).all():
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST,
            detail="Username already registered"
        )

    # Hash the user's password
    hashed_password = get_password_hash(user.pwd)
    
    # Store the user in the database
    newuser = Users(
        cusname = user.cusname,
        pwd = hashed_password,
        email = user.email,
        address = user.address,
        phone = user.phone,
        roles = 'Customer'
    )
    
    db.add(newuser)
    db.commit()
    db.refresh(newuser)
    
    newcart = add_cart(db, user.email)
    
    return newuser, newcart

@app.post("/u/si")
async def login_for_access_token(db: db_dependancy, form_data: OAuth2PasswordRequestForm = Depends()):
    user = authenticate_user(db, form_data.username, form_data.password)
    if not user:
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="Incorrect username or password",
            headers={"WWW-Authenticate": "Bearer"},
        )
    return user

@app.get("/getBooks")
async def get_books(db: db_dependancy, genre: str = None, title: str = None, author: str = None, isbn: str = None):
    query = db.query(Book)
    author_alias = aliased(Authors)
    genre_alias = aliased(Genres)
    publisher_alias = aliased(Publishers)
    # Filter by name if provided
    if title:
        query = (
            db.query(Book.isbn, Book.title, Book.bookcover, Book.des, Book.price, Book.pubyear, author_alias.auname, genre_alias.genre, publisher_alias.pubname).join(author_alias, Book.authorid == author_alias.authorid, isouter=True).join(genre_alias, Book.genreid == genre_alias.genreid, isouter=True).join(publisher_alias, Book.publisherid == publisher_alias.pubid, isouter=True)
            .filter(Book.title.ilike(f"%{title}%"))
        )
    
    # Filter by genre with a partial match if provided
    elif genre:
        query = (
            db.query(Book.isbn, Book.title, Book.bookcover, Book.des, Book.price, Book.pubyear, author_alias.auname, genre_alias.genre, publisher_alias.pubname).join(author_alias, Book.authorid == author_alias.authorid, isouter=True).join(genre_alias, Book.genreid == genre_alias.genreid, isouter=True).join(publisher_alias, Book.publisherid == publisher_alias.pubid, isouter=True)
            .filter(genre_alias.genre.ilike(f"%{genre}%"))
        )
    
    # Filter by author if provided
    elif author:
        query = (
            db.query(Book.isbn, Book.title, Book.bookcover, Book.des, Book.price, Book.pubyear, author_alias.auname, genre_alias.genre, publisher_alias.pubname).join(author_alias, Book.authorid == author_alias.authorid, isouter=True).join(genre_alias, Book.genreid == genre_alias.genreid, isouter=True).join(publisher_alias, Book.publisherid == publisher_alias.pubid, isouter=True)
            .filter(author_alias.auname.ilike(f"%{author}%"))
        )
    
    elif isbn:
        query = (
            db.query(Book.isbn, Book.title, Book.bookcover, Book.des, Book.price, Book.pubyear, author_alias.auname, genre_alias.genre, publisher_alias.pubname).join(author_alias, Book.authorid == author_alias.authorid, isouter=True).join(genre_alias, Book.genreid == genre_alias.genreid, isouter=True).join(publisher_alias, Book.publisherid == publisher_alias.pubid, isouter=True)
            .filter(Book.isbn.ilike(f"%{isbn}%"))
        )
    else:
        query = (
            db.query(Book.isbn, Book.title, Book.bookcover, Book.des, Book.price, Book.pubyear, author_alias.auname, genre_alias.genre, publisher_alias.pubname).join(author_alias, Book.authorid == author_alias.authorid, isouter=True).join(genre_alias, Book.genreid == genre_alias.genreid, isouter=True).join(publisher_alias, Book.publisherid == publisher_alias.pubid, isouter=True)
        )
    results = query.all()
    keys = ['isbn', 'title', 'bookcover', 'des', 'price', 'pubyear', 'author', 'genre', 'publisher']
    books = [dict(zip(keys, row)) for row in results]
    return books

@app.get("/cart")
def get_cart(db: db_dependancy, cart_id: int):
    # Kiểm tra xem giỏ hàng có tồn tại không
    cart = db.query(Cart).filter(Cart.cartid == cart_id).first()
    if not cart:
        raise HTTPException(status_code=404, detail="Cart not found")

    # Lấy các mục trong giỏ hàng
    cart_items = db.query(Cart_De).filter(Cart_De.cartid == cart_id).all()
    if not cart_items:
        return {"message": "Cart is empty", "items": []}

    items = []
    for item in cart_items:
        book = db.query(Book).filter(Book.isbn == item.isbn).first()
        if not book:
            raise HTTPException(
                status_code=404, detail=f"Book with ISBN {item.isbn} not found"
            )
        items.append({
            "isbn": item.isbn,
            "title": book.title,        # Lấy tiêu đề từ bảng Books
            "bookcover": book.bookcover, # Thêm bìa sách từ bảng Books
            "quantity": item.quantity,
            "price": book.price
        })

    return {"cart_id": cart_id, "items": items}


@app.get("/suggest")
def suggest(db: db_dependancy, id: int):
    author_alias = aliased(Authors)
    genre_alias = aliased(Genres)
    publisher_alias = aliased(Publishers)
    queryb = (
            db.query(Book.isbn, Book.title, Book.bookcover, Book.des, Book.price, Book.pubyear, author_alias.auname, genre_alias.genre, publisher_alias.pubname).join(author_alias, Book.authorid == author_alias.authorid, isouter=True).join(genre_alias, Book.genreid == genre_alias.genreid, isouter=True).join(publisher_alias, Book.publisherid == publisher_alias.pubid, isouter=True)
        )
    query = db.query(Keywords).filter(Keywords.cusid.cast(String).ilike(f"{id}")).order_by(Keywords.keyid.desc()).limit(5)
    results = query.all()
    resultsb = queryb.all()
    keys = []
    for i in results:
        keys.extend(i.keyword)
    books = []
    for row in resultsb:
        book = {
                "isbn": row[0],
                "title": row[1],
                "bookcover": row[2],
                "des": row[3],
                "price": row[4],
                "pubyear": row[5],
                "author": row[6],
                "genre": row[7],
                "publisher": row[8],
            }
        books.append(book)
    datab = pd.DataFrame(books)
    rec = isbnlist(recommend_keywords(keys, data=datab), datab)
    return rec

@app.post("/adminusers/")
def create_user(user: UserDat, db: db_dependancy):
    # Kiểm tra xem email đã tồn tại chưa
    existing_user = db.query(Users).filter(Users.email == user.email).first()
    if existing_user:
        raise HTTPException(status_code=400, detail="Email already registered")

    hashed_password = get_password_hash(user.pwd)

    # Tạo đối tượng người dùng mới
    new_user = Users(
        email=user.email,
        cusname=user.cusname,
        phone=user.phone,
        address=user.address,
        pwd=hashed_password,  # Nếu có hashing, sử dụng hàm băm mật khẩu trước khi lưu
        roles="Admin"  
    )

    # Lưu vào cơ sở dữ liệu
    db.add(new_user)
    db.commit()
    db.refresh(new_user)

    return {"message": "User created successfully", "user": new_user}

@app.post("/keys/add")
def add_keys(db: db_dependancy, id: int, key: str):
    keys = db.query(Keywords).filter(Keywords.cusid.cast(String).ilike(f"{id}"))
    key_item = Keywords(cusid = id, keyword = key)
    db.add(key_item)
    if keys.count() > 5:
        keys = keys.first()
        db.delete(keys)
    db.commit()
    return {"message": "Item added to cart", "item": key_item}

@app.post("/cart/add")
def add_item(db: db_dependancy, inp: CartAdd):
    cart = db.query(Cart).filter(Cart.cartid == inp.cusid).first()
    if not cart:
        raise HTTPException(status_code=404, detail="Cart not found")

    book = db.query(Book).filter(Book.isbn == inp.isbn).first()
    if not book:
        raise HTTPException(status_code=404, detail="Book not found")

    cart_item = db.query(Cart_De).filter(Cart_De.cartid == cart.cartid, Cart_De.isbn == inp.isbn).first()
    if cart_item:
        cart_item.quantity += inp.quantity
    else:
        cart_item = Cart_De(cartid=cart.cartid, isbn=inp.isbn, quantity=inp.quantity)
        db.add(cart_item)

    db.commit()
    db.refresh(cart_item)
    return {"message": "Item added to cart", "item": cart_item}

@app.post("/order/create")
def create_po(
    db: db_dependancy,
    inp: PODat
):
    # Kiểm tra giỏ hàng
    cart = db.query(Cart).filter(Cart.cusid == inp.cusid).first()
    if not cart:
        raise HTTPException(status_code=404, detail="Cart not found")

    cart_items = db.query(Cart_De).filter(Cart_De.cartid == cart.cartid).all()
    if not cart_items:
        raise HTTPException(status_code=400, detail="Cart is empty")

    # Tính tổng giá trị đơn hàng
    total = sum(
        item.quantity * db.query(Book).filter(Book.isbn == item.isbn).first().price
        for item in cart_items
    )

    # Lấy thông tin khách hàng
    customer = db.query(Users).filter(Users.cusid == inp.cusid).first()
    if not customer:
        raise HTTPException(status_code=404, detail="Customer not found")

    # Sử dụng địa chỉ và số điện thoại mới nếu được cung cấp
    order_address = inp.address if inp.address else customer.address
    order_phone = inp.phone if inp.phone else customer.phone

    # Tạo đơn hàng
    po = POrder(
        cusid=inp.cusid,
        cusname=customer.cusname,
        total=total,
        address=order_address,
        phone=order_phone,
        datepo=datetime.now().isoformat(),
    )
    db.add(po)
    db.commit()
    db.refresh(po)

    # Tạo chi tiết đơn hàng
    for item in cart_items:
        book = db.query(Book).filter(Book.isbn == item.isbn).first()
        po_detail = POrder_De(
            poid=po.poid,
            isbn=item.isbn,
            quantity=item.quantity,
            price=book.price,
        )
        db.add(po_detail)

    # Xóa giỏ hàng sau khi đặt đơn hàng
    db.query(Cart_De).filter(Cart_De.cartid == cart.cartid).delete()
    db.commit()

    return {"message": "Order created successfully", "order": po}


@app.put("/cart/update")
def update_item(db: db_dependancy, inp: CartAdd ):
    cart_item = db.query(Cart_De).filter(Cart_De.cartid == inp.cusid, Cart_De.isbn == inp.isbn).first()
    if not cart_item:
        raise HTTPException(status_code=404, detail="Item not found in cart")

    if inp.quantity <= 0:
        db.delete(cart_item)
    else:
        cart_item.quantity = inp.quantity

    db.commit()
    return {"message": "Cart item updated", "item": cart_item}

@app.put("/user/update")
def update_user_info(db: db_dependancy, customer_id: int, email: str = None, address: str = None, phone: str = None):
    user = db.query(Users).filter(Users.cusid == customer_id).first()
    if not user:
        raise HTTPException(status_code=404, detail="User not found")

    if email:
        user.email = email
    if address:
        user.address = address
    if phone:
        user.phone = phone

    db.commit()
    db.refresh(user)
    return {"message": "User info updated", "user": user}

@app.delete("/cart/delete")
def delete_item(db: db_dependancy, cart_id: int, isbn: str):
    cart_item = db.query(Cart_De).filter(Cart_De.cartid == cart_id, Cart_De.isbn == isbn).first()
    if not cart_item:
        raise HTTPException(status_code=404, detail="Item not found in cart")

    db.delete(cart_item)
    db.commit()
    return {"message": "Item deleted from cart"}

# Admin
with open("books_data.json", "r") as f:
    books_data = json.load(f)
with open("authors_data.json", "r") as f:
    authors_data = json.load(f)
with open("genres_data.json", "r") as f:
    genres_data = json.load(f)
with open("publishers_data.json", "r") as f:
    publishers_data = json.load(f)

@app.post("/bulk")
async def addBulk(db: db_dependancy):
    for author in authors_data:
        # Create a Book instance with the necessary fields
        new_author = Authors(
            auname = author['Name']
        )

        # Add the book to the session
        db.add(new_author)
    db.commit()
    for genres in genres_data:
        # Create a Book instance with the necessary fields
        new_genre = Genres(
            genre = genres['Name']
        )

        # Add the book to the session
        db.add(new_genre)
    db.commit()
    for pub in publishers_data:
        # Create a Book instance with the necessary fields
        new_pub = Publishers(
            pubname = pub['Name'],
            address = pub['Address'],
            phone = pub['Phone']
        )

        # Add the book to the session
        db.add(new_pub)
    db.commit()
    for book in books_data:
        # Create a Book instance with the necessary fields
        new_book = Book(
            isbn=book['ISBN'],
            title=book['Title'],
            publisherid=book['Publisher_ID'],
            pubyear=book['Published_Year'],
            genreid=book['Genre_IDs'],
            des=book['Description'],
            price=book['Price'],
            bookcover=book['Book_Cover'],
            authorid=book['Author_IDs']
        )

        # Add the book to the session
        db.add(new_book)
    # Commit all the books to the database at once
    db.commit()
    
    return {"msg": "Books successfully added"}

# admin get

# books (above)

# users
@app.get("/getUsers/")
async def get_users(db: db_dependancy, name: str = None):
    # Filter by name if provided
    if name:
        query = db.query(Users).filter(Users.cusname.ilike(f"%{name}%"))
    else: #query all users 
        query = db.query(Users)
    results = query.all()
    return results

@app.get("/getPOdetails")
async def get_podes(db: db_dependancy, id: str = None):
    pos_alias = aliased(POrder)
    # Filter by name if provided
    if id:
        query =(
             db.query(POrder_De.isbn, POrder_De.price, POrder_De.quantity, pos_alias.cusid, pos_alias.cusname, pos_alias.datepo)
             .join(pos_alias, pos_alias.poid == POrder_De.poid, isouter=True).filter(pos_alias.poid.ilike(f"%{id}%"))
        )
    else: #query all users 
        query =(
             db.query(POrder_De.isbn, POrder_De.price, POrder_De.quantity, pos_alias.cusid, pos_alias.cusname, pos_alias.datepo)
             .join(pos_alias, pos_alias.poid == POrder_De.poid, isouter=True)
        )
    results = query.all()
    keys = ['isbn', 'price', 'quantity', 'cusid', 'cusname', 'datepo']
    podes_res = [dict(zip(keys, row)) for row in results]
    return podes_res

@app.get("/getKeys/")
async def get_users(db: db_dependancy, id: str = None):
    # Filter by name if provided
    if id:
        query = db.query(Keywords).filter(Keywords.cusid.cast(String).ilike(f"{id}"))
    else: #query all users 
        query = db.query(Keywords)
    results = query.all()
    return results

@app.get("/download-report")
async def download_report(db: db_dependancy):
    data = pojson(db = db)
    file_path = call(data)
    return FileResponse('bookstore_report.pdf', media_type="application/pdf", filename='bookstore_report.pdf')

@app.get("/getWHitems/")
async def get_whitems(db: db_dependancy, isbn: str = None, id: str = None):
    whs_alias = aliased(Warehouses)
    # Filter by name if provided
    if isbn:
        query =(
             db.query(Warehouse_Items.whid, Warehouse_Items.isbn, Warehouse_Items.quantity, whs_alias.address, whs_alias.phone)
             .join(whs_alias, whs_alias.whid == Warehouse_Items.whid, isouter=True).filter(Warehouse_Items.isbn.ilike(f"%{isbn}%"))
        )
    elif id:
        query =(
             db.query(Warehouse_Items.whid, Warehouse_Items.isbn, Warehouse_Items.quantity, whs_alias.address, whs_alias.phone)
             .join(whs_alias, whs_alias.whid == Warehouse_Items.whid, isouter=True).filter(Warehouse_Items.whid.cast(String).ilike(f"%{id}%"))
        )
    else: #query all users 
        query =(
             db.query(Warehouse_Items.whid, Warehouse_Items.isbn, Warehouse_Items.quantity, whs_alias.address, whs_alias.phone)
             .join(whs_alias, whs_alias.whid == Warehouse_Items.whid, isouter=True)
        )
    results = query.all()
    keys = ['whid', 'isbn', 'quantity', 'address', 'phone']
    items_res = [dict(zip(keys, row)) for row in results]
    return items_res

@app.get("/getWHsinfo/")
async def get_whitems(db: db_dependancy, id: str = None):
    # Filter by name if provided
    if id:
        query = db.query(Warehouses).filter(Warehouses.whid.cast(String).ilike(f"{id}"))
    else: #query all users 
        query = db.query(Warehouses)
    results = query.all()
    return results

@app.get("/orders")
def get_orders(db: db_dependancy):
    orders = db.query(POrder)
    results = orders.all()
    return results

@app.get("/authors")
def get_orders(db: db_dependancy):
    orders = db.query(Authors)
    results = orders.all()
    return results

@app.get("/pub")
def get_orders(db: db_dependancy):
    orders = db.query(Publishers)
    results = orders.all()
    return results

@app.get("/genres")
def get_orders(db: db_dependancy):
    orders = db.query(Genres)
    results = orders.all()
    return results
# admin post
# POrder detail
@app.post("/books/")
def create_book(
    db: db_dependancy,
    isbn: str,
    title: str,
    author_name: str,
    publisher_name: str,
    genre_name: str,
    price: float,
    description: str,
    book_cover: str,
    pub_year: int
):
    isbn = db.query(Book).filter(Book.isbn == isbn).first()
    if isbn:
        return {"message": "got already"}
    # Kiểm tra hoặc thêm tác giả
    author = db.query(Authors).filter(Authors.auname == author_name).first()
    if not author:
        author = Authors(auname=author_name)
        db.add(author)
        db.commit()
        db.refresh(author)

    # Kiểm tra hoặc thêm thể loại
    genre = db.query(Genres).filter(Genres.genre == genre_name).first()
    if not genre:
        genre = Genres(genre=genre_name)
        db.add(genre)
        db.commit()
        db.refresh(genre)

    # Kiểm tra hoặc thêm nhà xuất bản
    publisher = db.query(Publishers).filter(Publishers.pubname == publisher_name).first()
    if not publisher:
        publisher = Publishers(pubname=publisher_name)
        db.add(publisher)
        db.commit()
        db.refresh(publisher)

    # Thêm sách
    book = Book(
        isbn=isbn,
        title=title,
        authorid=author.authorid,
        genreid=genre.genreid,
        publisherid=publisher.pubid,
        price=price,
        des=description,
        bookcover=book_cover,
        pubyear=pub_year
    )
    db.add(book)
    db.commit()
    db.refresh(book)

    return {"message": "Book created successfully", "book": book}

@app.post("/warehouses/")
def create_warehouse(db: db_dependancy, phone: str, address: str):
    warehouse = Warehouses(phone=phone, address=address)
    db.add(warehouse)
    db.commit()
    db.refresh(warehouse)
    return {"message": "Warehouse created successfully", "warehouse": warehouse}

@app.post("/warehouses/{warehouse_id}/books/")
def add_books_to_warehouse(db: db_dependancy, warehouse_id: int, isbn: str, quantity: int):
    # Kiểm tra kho có tồn tại không
    warehouse = db.query(Warehouses).filter(Warehouses.whid == warehouse_id).first()
    if not warehouse:
        raise HTTPException(status_code=404, detail="Warehouse not found")

    # Kiểm tra sách có tồn tại trong kho không
    warehouse_item = db.query(Warehouse_Items).filter(
        Warehouse_Items.whid == warehouse_id,
        Warehouse_Items.isbn == isbn
    ).first()

    if warehouse_item:
        # Cập nhật số lượng
        warehouse_item.quantity += quantity
    else:
        # Thêm sách mới
        warehouse_item = Warehouse_Items(whid=warehouse_id, isbn=isbn, quantity=quantity)
        db.add(warehouse_item)

    db.commit()
    db.refresh(warehouse_item)
    return {"message": "Book added to warehouse", "warehouse_item": warehouse_item}

with open("customers.json", "r") as f:
    customers_data = json.load(f)

@app.post("/bulkU")
async def addBulkU(db: db_dependancy):
    for customer in customers_data:
        # Create a Book instance with the necessary fields
        new_cus = Users(
            email = customer['email'],
            cusname = customer['cusname'],
            roles = customer['roles'],
            phone = customer['phone'],
            address = customer['address'],
            pwd = customer['pwd']
        )

        # Add the book to the session
        db.add(new_cus)
    db.commit()
    
    return {"msg": "Users successfully added"}

@app.post("/bulkcart")
async def addBulkCart(db: db_dependancy):
    for customer in customers_data:
        # Create a Book instance with the necessary fields
        new_cart = add_cart(db, customer['email'])
    db.commit()
    
    return {"msg": "Carts successfully added"}

with open("purchase_orders.json", "r") as f:
    pos_data = json.load(f)

@app.post("/bulkPO")
async def addBulkPO(db: db_dependancy):
    for po in pos_data:
        # Create a Book instance with the necessary fields
        new_po = POrder(
            cusid = po['cusid'],
            cusname = po['cusname'],
            total = po['total'], 
            address = po['address'],
            phone = po['phone'],
            datepo = po['datepo']
        )

        # Add the book to the session
        db.add(new_po)
    db.commit()
    
    return {"msg": "POs successfully added"}

with open("purchase_order_details.json", "r") as f:
    podes_data = json.load(f)

@app.post("/bulkPODE")
async def addBulkPODE(db: db_dependancy):
    for po in podes_data:
        # Create a Book instance with the necessary fields
        new_po = POrder_De(
            poid = po['poid'],
            isbn = po['isbn'],
            quantity = po['quantity'], 
            price = po['price']
        )

        # Add the book to the session
        db.add(new_po)
    db.commit()
    
    return {"msg": "PODEs successfully added"}

with open("keywords.json", "r") as f:
    keys_data = json.load(f)

@app.post("/bulkKeys")
async def addBulkKeys(db: db_dependancy):
    for key in keys_data:
        # Create a Book instance with the necessary fields
        new_key = Keywords(
            cusid = key['cusid'],
            keyword = key['keyword']
        )

        # Add the book to the session
        db.add(new_key)
    db.commit()
    
    return {"msg": "Keys successfully added"}

with open("warehouses.json", "r") as f:
    whs_data = json.load(f)

@app.post("/bulkWHs")
async def addBulkWHs(db: db_dependancy):
    for wh in whs_data:
        # Create a Book instance with the necessary fields
        new_wh = Warehouses(
            phone = wh['phone'],
            address = wh['address']
        )

        # Add the book to the session
        db.add(new_wh)
    db.commit()
    
    return {"msg": "Warehouses successfully added"}

with open("warehouse_items.json", "r") as f:
    whitems_data = json.load(f)

@app.post("/bulkWHitems")
async def addBulkWHitems(db: db_dependancy):
    for item in whitems_data:
        # Create a Book instance with the necessary fields
        new_item = Warehouse_Items(
            whid = item['whid'],
            isbn = item['isbn'],
            quantity = item['quantity']
        )

        # Add the book to the session
        db.add(new_item)
    db.commit()
    
    return {"msg": "Warehouse's Items successfully added"}

# PUT

@app.put("/books/{isbn}/")
def update_book(db: db_dependancy, isbn: str, title: str = None, price: float = None, author_id: int = None, description: str = None, pub_year: int = None, genre_id: int = None):
    book = db.query(Book).filter(Book.isbn == isbn).first()
    if not book:
        raise HTTPException(status_code=404, detail="Book not found")

    if title:
        book.title = title
    if price:
        book.price = price
    if author_id:
        book.authorid = author_id
    if description:
        book.des = description
    if pub_year:
        book.pubyear = pub_year
    if genre_id:
        book.genreid = genre_id

    db.commit()
    db.refresh(book)
    return {"message": "Book updated successfully", "book": book}

@app.put("/warehouses/{warehouse_id}/")
def update_warehouse(db: db_dependancy, warehouse_id: int, address: str = None, phone: str = None):
    warehouse = db.query(Warehouses).filter(Warehouses.whid == warehouse_id).first()
    if not warehouse:
        raise HTTPException(status_code=404, detail="Warehouse not found")

    if address:
        warehouse.address = address
    if phone:
        warehouse.phone = phone

    db.commit()
    db.refresh(warehouse)
    return {"message": "Warehouse updated successfully", "warehouse": warehouse}

@app.put("/warehouses/{warehouse_id}/books/{isbn}/")
def update_book_quantity(db: db_dependancy, warehouse_id: int, isbn: str, quantity: int):
    warehouse_item = db.query(Warehouse_Items).filter(
        Warehouse_Items.whid == warehouse_id,
        Warehouse_Items.isbn == isbn
    ).first()

    if not warehouse_item:
        raise HTTPException(status_code=404, detail="Book not found in warehouse")

    warehouse_item.quantity += quantity
    if warehouse_item.quantity < 0:
        raise HTTPException(status_code=400, detail="Quantity cannot be negative")

    db.commit()
    db.refresh(warehouse_item)
    return {"message": "Book quantity updated successfully", "warehouse_item": warehouse_item}

@app.put("/publishers/{publisher_id}/")
def update_publisher(db: db_dependancy, publisher_id: int, pubname: str = None, address: str = None, phone: str = None):
    publisher = db.query(Publishers).filter(Publishers.pubid == publisher_id).first()
    if not publisher:
        raise HTTPException(status_code=404, detail="Publisher not found")

    if pubname:
        publisher.pubname = pubname
    if address:
        publisher.address = address
    if phone:
        publisher.phone = phone

    db.commit()
    db.refresh(publisher)
    return {"message": "Publisher updated successfully", "publisher": publisher}

# DELETE

@app.delete("/users/{user_id}/")
def delete_user(db: db_dependancy, user_id: int):
    user = db.query(Users).filter(Users.cusid == user_id).first()
    if not user:
        raise HTTPException(status_code=404, detail="User not found")

    # Xóa các liên kết liên quan
    db.query(Cart_De).filter(Cart_De.cartid == user_id).delete()
    db.query(Cart).filter(Cart.cusid == user_id).delete()
    db.query(POrder_De).filter(POrder_De.poid.in_(
        db.query(POrder.poid).filter(POrder.cusid == user_id)
    )).delete()
    db.query(POrder).filter(POrder.cusid == user_id).delete()
    db.query(Keywords).filter(Keywords.cusid == user_id).delete()

    # Xóa người dùng
    db.delete(user)
    db.commit()

    return {"message": "User and related data deleted successfully"}

@app.delete("/books/{isbn}/")
def delete_book(db: db_dependancy, isbn: str):
    book = db.query(Book).filter(Book.isbn == isbn).first()
    if not book:
        raise HTTPException(status_code=404, detail="Book not found")

    # Xóa các liên kết liên quan
    db.query(Warehouse_Items).filter(Warehouse_Items.isbn == isbn).delete()
    db.query(Cart_De).filter(Cart_De.isbn == isbn).delete()
    db.query(POrder_De).filter(POrder_De.isbn == isbn).delete()

    # Xóa sách
    db.delete(book)
    db.commit()

    return {"message": "Book and related data deleted successfully"}

@app.delete("/warehouses/{warehouse_id}/")
def delete_warehouse(db: db_dependancy, warehouse_id: int):
    warehouse = db.query(Warehouses).filter(Warehouses.whid == warehouse_id).first()
    if not warehouse:
        raise HTTPException(status_code=404, detail="Warehouse not found")

    # Xóa các sách trong kho
    db.query(Warehouse_Items).filter(Warehouse_Items.whid == warehouse_id).delete()

    # Xóa kho sách
    db.delete(warehouse)
    db.commit()

    return {"message": "Warehouse and related data deleted successfully"}

@app.delete("/warehouses/{warehouse_id}/books/{isbn}/")
def delete_book_from_warehouse(db: db_dependancy, warehouse_id: int, isbn: str):
    warehouse_item = db.query(Warehouse_Items).filter(
        Warehouse_Items.whid == warehouse_id,
        Warehouse_Items.isbn == isbn
    ).first()

    if not warehouse_item:
        raise HTTPException(status_code=404, detail="Book not found in warehouse")

    # Xóa sách khỏi kho
    db.delete(warehouse_item)
    db.commit()

    return {"message": "Book removed from warehouse successfully"}

@app.delete("/authors/{author_id}/")
def delete_author(db: db_dependancy, author_id: int):
    author = db.query(Authors).filter(Authors.authorid == author_id).first()
    if not author:
        raise HTTPException(status_code=404, detail="Author not found")

    # Xóa sách của tác giả nếu cần
    db.query(Book).filter(Book.authorid == author_id).delete()

    # Xóa tác giả
    db.delete(author)
    db.commit()

    return {"message": "Author and related books deleted successfully"}

@app.delete("/publishers/{publisher_id}/")
def delete_publisher(db: db_dependancy, publisher_id: int):
    publisher = db.query(Publishers).filter(Publishers.pubid == publisher_id).first()
    if not publisher:
        raise HTTPException(status_code=404, detail="Publisher not found")

    # Xóa sách của nhà xuất bản nếu cần
    db.query(Book).filter(Book.publisherid == publisher_id).delete()

    # Xóa nhà xuất bản
    db.delete(publisher)
    db.commit()

    return {"message": "Publisher and related books deleted successfully"}

@app.delete("/genres/{genre_id}/")
def delete_genre(db: db_dependancy, genre_id: int):
    genre = db.query(Genres).filter(Genres.genreid == genre_id).first()
    if not genre:
        raise HTTPException(status_code=404, detail="Genre not found")

    # Xóa sách thuộc thể loại nếu cần
    db.query(Book).filter(Book.genreid == genre_id).delete()

    # Xóa thể loại
    db.delete(genre)
    db.commit()

    return {"message": "Genre and related books deleted successfully"}

# AI

# API Endpoints
@app.post("/chat")
def chat(request: QueryRequest):
    try:
        # Retrieve relevant documents from the chatbot
        retrieved_docs = bot.retrieve_relevant_docs(request.question)

        # Call the chat chain
        result = bot.chain.invoke({
            "context": request.context,
            "retrieved_docs": retrieved_docs,
            "question": request.question
        })

        return {
            "answer": result,
            "updated_context": request.context + f"\nUser: {request.question}\nAI: {result}"
        }

    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))