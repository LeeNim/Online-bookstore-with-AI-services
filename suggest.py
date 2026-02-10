import pickle
import requests
import pandas as pd
from sklearn.feature_extraction.text import CountVectorizer
from sklearn.metrics.pairwise import cosine_similarity

# books = pickle.load(open('books_list.pkl', 'rb'))
# similarity = pickle.load(open('similarity.pkl', 'rb'))
def get_similarity(df):
    # Tạo DataFrame và thêm trường 'tags' tổng hợp
    df['tags'] = df['title'] + ' ' + df['author'] + ' ' + df['genre'] + ' ' + df['des']
    
    # Vector hóa các từ khóa tổng hợp
    vectorizer = CountVectorizer(max_features=10000, stop_words='english')
    vector = vectorizer.fit_transform(df['tags'].values.astype('U')).toarray()
    return df, vector, vectorizer


def recommend_keywords(keywords, top_n=10, data=[]):

    # Lấy dữ liệu và vector hóa
    df, vector, vectorizer = get_similarity(data)
    
    # Chuyển đổi input thành một chuỗi
    if isinstance(keywords, list):
        input_string = ' '.join(keywords)
    else:
        input_string = keywords
    
    # Vector hóa chuỗi input
    input_vector = vectorizer.transform([input_string]).toarray()
    
    # Tính độ tương đồng cosine giữa input và các sách
    similarity = cosine_similarity(input_vector, vector)
    
    # Lấy top N cuốn sách có độ tương đồng cao nhất
    similar_indices = similarity[0].argsort()[-top_n:][::-1]
    recommended_isbns = df.iloc[similar_indices]['isbn'].tolist()
    
    return recommended_isbns

def isbnlist(isbns, data):
    result = []
    for i in isbns:
        matching_rows = data[data['isbn'] == i]
        result.extend(matching_rows.to_dict(orient='records'))
    return result
