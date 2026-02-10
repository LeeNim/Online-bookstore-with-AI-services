# Online Bookstore with AI Services

## 📖 Project Description
This is a comprehensive backend API for an Online Bookstore, featuring advanced AI capabilities. The system supports full e-commerce functionality including user management, product browsing, cart operations, and order processing. Distinctively, it integrates a local LLM (Large Language Model) via Ollama to provide an intelligent assistant named **Eimi**.

## ✨ Features
- **User Management**: Secure Signup, Login, and Profile management with JWT authentication.
- **Product Catalog**: extensive book management with search by Title, Author, Genre, and ISBN.
- **Shopping Cart & Orders**: Full functional cart and order processing workflow.
- **Admin Dashboard**: Bulk upload capabilities for Books, Users, and specialized administrative endpoints.
- **AI Assistant 'Eimi'**: 
    - Powered by **Ollama (Llama 3.2)** and **LangChain**.
    - **RAG (Retrieval-Augmented Generation)** implemented with **ChromaDB** and **SentenceTransformers** to provide accurate answers based on the bookstore's specific inventory.
    - Interactive chat interface for user support and recommendations.
- **Reporting**: Automated PDF report generation.

## 🛠 Tech Stack
- **Framework**: [FastAPI](https://fastapi.tiangolo.com/)
- **Language**: Python 3.x
- **Database**: SQL (via SQLAlchemy), ChromaDB (Vector Database)
- **AI/ML**: 
    - LangChain
    - Ollama
    - SentenceTransformers (`all-MiniLM-L6-v2`)
- **Other Tools**: Pandas, ReportLab (likely for PDF generation)

## 🚀 Setup & Installation

### Prerequisites
- Python 3.8+
- [Ollama](https://ollama.com/) installed and running locally

### Installation
1. **Clone the repository**
   ```bash
   git clone https://github.com/LeeNim/Online-bookstore-with-AI-services.git
   cd Online-bookstore-with-AI-services
   ```

2. **Install dependencies**
   ```bash
   pip install -r requirements.txt
   ```

3. **Setup Database**
   - Ensure your SQL database is running and configured in `database.py`.
   - Run migrations if applicable (or let SQLAlchemy create tables on startup).

4. **Run the AI Model**
   - Make sure Ollama is running (`ollama serve`).
   - Pull the required model:
     ```bash
     ollama pull llama3.2
     ```

5. **Start the Server**
   ```bash
   uvicorn main:app --reload
   ```

## 📝 Usage
- **API Documentation**: Go to `http://localhost:8000/docs` to see the interactive Swagger UI.
- **AI Chat**: Interact with the bot endpoint or console (depending on implementation in `bot.py` or connected frontend).

## 📂 Project Structure
- `main.py`: Entry point and API route definitions.
- `models.py`: Database models (SQLAlchemy).
- `bot.py`: AI logic, LangChain chain, and RAG implementation.
- `pdfbuild.py`: PDF report generation logic.
- `data/`: Contains dataset JSONs and other resources.

## 🛡 License
[MIT](LICENSE)
