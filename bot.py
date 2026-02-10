from langchain_ollama import OllamaLLM
from langchain_core.prompts import ChatPromptTemplate

import pandas as pd
from sentence_transformers import SentenceTransformer
import chromadb


########## RAG CHAT BOT ################
data = pd.read_csv('bookstore-data.csv')

client = chromadb.Client()
collection = client.get_or_create_collection(name="bookstore")

embedding_model = SentenceTransformer('all-MiniLM-L6-v2')

documents = data.apply(
    lambda row: {
        "id": row['isbn'],  # Use ISBN as the unique identifier
        "text": f"Title: {row['title']}, Author: {row['author']}, Genre: {row['genre']}, "
                f"Publisher: {row['publisher']}, Year: {row['pubyear']}, Price: ${row['price']:.2f}, "
                f"Description: {row['des']}"
    },
    axis=1
).tolist()

for doc in documents:
    embedding = embedding_model.encode(doc['text']).tolist()
    collection.add(
        ids=[str(doc['id'])],
        documents=[doc['text']],
        metadatas=[{"id": doc['id']}],
        embeddings=[embedding]
    )

def retrieve_relevant_docs(query):
    query_embedding = embedding_model.encode(query).tolist()
    results = collection.query(query_embeddings=[query_embedding], n_results=3)
    return "\n".join(results['documents'][0])  # Combine the top 3 results into one string



########## CONVERSATION CHAT BOT ################
template = """
You are a very helpful and friendly assistant for my bookstore app.
You are personalized for each user. Your name is Eimi.

Here is information about books of our bookstore app that really help:
{retrieved_docs}

Here is the conversation history: {context}

Question: {question}

Answer:
"""

model = OllamaLLM(model='llama3.2' , base_url="http://192.168.1.8:11434")
prompt = ChatPromptTemplate.from_template(template=template)
chain = prompt | model

def handle_conversation():
    context = ""
    print('Hi, I am Eimi, if you have any question or need support, just ask me!')
    print('Type exit to quit')
    while True:
        user_input = input('You: ')
        if user_input.lower() == 'exit':
            break
        retrieved_docs = retrieve_relevant_docs(user_input)
        result = chain.invoke({"context": context, "retrieved_docs": retrieved_docs, "question":{user_input}})
        print('Eimi: ', result)
        context += f"\nUser: {user_input}\nAI: {result}"
