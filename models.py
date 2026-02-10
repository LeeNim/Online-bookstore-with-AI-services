from sqlalchemy import Boolean, Column, ForeignKey, Integer, String, VARCHAR, Table, Float, Text
from sqlalchemy.orm import relationship
from database import Base
from pydantic import BaseModel

class Users(Base):
    __tablename__ = 'customer'
    
    cusid = Column(Integer, primary_key=True, index=True)
    email = Column(String)
    cusname = Column(String)
    phone = Column(String)
    address = Column(String)
    roles = Column(String)
    pwd = Column(String)
    
    cart = relationship('Cart', back_populates='customer')
    keyword = relationship('Keywords', back_populates='customer')
    porder = relationship('POrder', back_populates='customer')

class UserDat(BaseModel):
    email: str
    cusname: str
    phone: str
    address: str
    pwd: str

class CartAdd(BaseModel):
    cusid: int
    isbn: str
    quantity: int

class PODat(BaseModel):
    cusid: int
    address: str
    phone: int

class Authors(Base):
    __tablename__ = 'authors'

    authorid = Column(Integer, primary_key=True)
    auname = Column(String)
    
    books = relationship('Book', back_populates='author')

class Cart(Base):
    __tablename__ = 'cart'

    cartid = Column(Integer, primary_key=True)
    cusid = Column(Integer, ForeignKey('customer.cusid'))
    
    customer = relationship('Users', back_populates='cart')
    cartde = relationship('Cart_De', back_populates='cart')

class Cart_De(Base):
    __tablename__ = 'cart_detail'

    detid = Column(Integer, primary_key=True)
    cartid = Column(Integer, ForeignKey('cart.cartid'))
    isbn = Column(String, ForeignKey('books.isbn'))
    quantity = Column(Integer)
    
    cart = relationship('Cart', back_populates='cartde')
    books = relationship('Book', back_populates='cartde')

class Genres(Base):
    __tablename__ = 'genres'

    genreid = Column(Integer, primary_key=True)
    genre = Column(String)
    
    books = relationship('Book', back_populates='genre')

class Keywords(Base):
    __tablename__ = 'keywords'

    keyid = Column(Integer, primary_key=True)
    cusid = Column(Integer, ForeignKey('customer.cusid'))
    keyword = Column(String)
    
    customer = relationship('Users', back_populates='keyword')

class POrder(Base):
    __tablename__ = 'porder'

    poid = Column(Integer, primary_key=True)
    cusid = Column(Integer, ForeignKey('customer.cusid'))
    cusname = Column(String)
    total = Column(Float)
    address = Column(String)
    phone = Column(String)
    datepo = Column(String)
    
    customer = relationship('Users', back_populates='porder')
    porder_de = relationship('POrder_De', back_populates='porder')

class POrder_De(Base):
    __tablename__ = 'porder_detail'

    podeid = Column(Integer, primary_key=True)
    poid = Column(Integer, ForeignKey('porder.poid'))
    isbn = Column(String, ForeignKey('books.isbn'))
    quantity = Column(Integer)
    price = Column(Float)
    
    porder = relationship('POrder', back_populates='porder_de')
    books = relationship('Book', back_populates='porder_de')

class Publishers(Base):
    __tablename__ = 'publishers'

    pubid = Column(Integer, primary_key=True)
    pubname = Column(String)
    address = Column(String)
    phone = Column(String)
    
    books = relationship('Book', back_populates='publisher')

class Warehouses(Base):
    __tablename__ = 'warehouses'

    whid = Column(Integer, primary_key=True)
    phone = Column(String)
    address = Column(String)

    wh_item = relationship('Warehouse_Items', back_populates='warehouse')
    
class Warehouse_Items(Base):
    __tablename__ = 'warehouse_items'

    itemid = Column(Integer, primary_key=True)
    whid = Column(Integer, ForeignKey('warehouses.whid'))
    isbn = Column(String, ForeignKey('books.isbn'))
    quantity = Column(Integer)
    
    warehouse = relationship('Warehouses', back_populates='wh_item')
    books = relationship('Book', back_populates='wh_item')
    
class Book(Base):
    __tablename__ = 'books'

    isbn = Column(String, primary_key=True)
    bookcover = Column(String)
    title = Column(String)
    publisherid = Column(Integer, ForeignKey('publishers.pubid'))
    pubyear = Column(Integer)
    genreid = Column(Integer, ForeignKey('genres.genreid'))
    des = Column(Text)
    price = Column(Float)
    authorid = Column(Integer, ForeignKey('authors.authorid'))
    
    publisher = relationship('Publishers', back_populates='books')
    author = relationship('Authors', back_populates='books')
    genre = relationship('Genres', back_populates='books')
    cartde = relationship('Cart_De', back_populates='books')
    porder_de = relationship('POrder_De', back_populates='books')
    wh_item = relationship('Warehouse_Items', back_populates='books')

class QueryRequest(BaseModel):
    question: str
    context: str = ""