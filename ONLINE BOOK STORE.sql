CREATE DATABASE ONLINE_BOOK_STORE
USE ONLINE_BOOK_STORE

CREATE TABLE Books (
book_id INT PRIMARY KEY ,
title VARCHAR (100) NOT NULL,
genre VARCHAR (100) NOT NULL,
price DECIMAL (10,2),
published_year INT,
author_id  INT ,
FOREIGN KEY (author_id) REFERENCES Authors (author_id)
);

CREATE TABLE Authors (
author_id INT PRIMARY KEY ,
name VARCHAR (100) NOT NULL,
country VARCHAR (100) NOT NULL
);

CREATE TABLE customers (
customer_id INT PRIMARY KEY ,
name VARCHAR (100) NOT NULL,
email  VARCHAR (100) NOT NULL,
phone INT ,
city  VARCHAR (100) NOT NULL
);
ALTER TABLE customers 
MODIFY COLUMN phone VARCHAR(100);

CREATE TABLE orders (
order_id INT PRIMARY KEY ,
customer_id INT,
FOREIGN KEY (customer_id) REFERENCES customers (customer_id),
order_date INT,
total_amount DECIMAL(10,2)
);

ALTER TABLE orders 
MODIFY COLUMN order_date VARCHAR(100);

CREATE TABLE order_detail (
orderdetail_id INT PRIMARY KEY,
order_id INT,
FOREIGN KEY (order_id) REFERENCES orders (order_id),
book_id INT,
FOREIGN KEY (book_id) REFERENCES Books (book_id),
qunatity INT
);

ALTER TABLE order_detail 
RENAME COLUMN qunatity TO quantity;

INSERT INTO Authors (author_id, name, country) VALUES
(1, 'Chetan Bhagat', 'India'),
(2, 'J.K. Rowling', 'UK'),
(3, 'George R.R. Martin', 'USA'),
(4, 'Arundhati Roy', 'India'),
(5, 'Dan Brown', 'USA');


INSERT INTO Books (book_id, title, genre, price, published_year, author_id) VALUES
(101, 'Five Point Someone', 'Fiction', 350, 2004, 1),
(102, 'Half Girlfriend', 'Romance', 400, 2014, 1),
(103, 'Harry Potter and the Sorcerer''s Stone', 'Fantasy', 650, 1997, 2),
(104, 'Harry Potter and the Deathly Hallows', 'Fantasy', 850, 2007, 2),
(105, 'A Game of Thrones', 'Fantasy', 900, 1996, 3),
(106, 'A Clash of Kings', 'Fantasy', 950, 1998, 3),
(107, 'The God of Small Things', 'Literary Fiction', 500, 1997, 4),
(108, 'The Da Vinci Code', 'Thriller', 700, 2003, 5),
(109, 'Inferno', 'Thriller', 750, 2013, 5),
(110, 'Origin', 'Thriller', 800, 2017, 5);





INSERT INTO customers (customer_id, name, email, phone, city) VALUES
(201, 'Rohit Sharma', 'rohit@gmail.com', '9876543210', 'Delhi'),
(202, 'Priya Verma', 'priya@yahoo.com', '9876501234', 'Mumbai'),
(203, 'Amit Patel', 'amit@gmail.com', '9898989898', 'Ahmedabad'),
(204, 'Sneha Gupta', 'sneha@hotmail.com', '9123456780', 'Delhi'),
(205, 'John Smith', 'john.smith@gmail.com', '9988776655', 'London');



DROP DATABASE online_book_store;

INSERT INTO orders (order_id, customer_id, order_date, total_amount) VALUES
(301, 201, '2023-06-15', 1250),
(302, 202, '2023-07-20', 900),
(303, 203, '2023-07-25', 1600),
(304, 204, '2023-08-10', 750),
(305, 201, '2023-09-05', 950),
(306, 205, '2023-09-12', 1550);

SHOW DATABASES;

SELECT*FROM order_detail;

INSERT INTO order_detail (orderdetail_id, order_id, book_id, quantity) VALUES
(401, 301, 101, 1),   
(402, 301, 103, 1),   
(403, 302, 108, 1),   
(404, 302, 107, 1),   
(405, 303, 105, 1),   
(406, 303, 106, 1),   
(407, 303, 109, 1),   
(408, 304, 102, 1),   
(409, 305, 104, 1),   
(410, 305, 110, 1),   
(411, 306, 108, 1),   
(412, 306, 109, 1),   
(413, 306, 110, 1);  

#List all books with their price and published year.
SELECT title , price, published_year FROM Books;

#Show all authors from India.
SELECT * FROM authors WHERE country= 'India';

#Retrieve the names of all customers living in Delhi.
SELECT* FROM customers WHERE city='Delhi';

#Display all orders placed after 1st August 2023.
SELECT* FROM orders WHERE order_date >'2023-08-01';

#Find the details of books that cost more than ₹700.
SELECT* FROM Books WHERE price >'700';

####Intermediate Level###

#Show all books along with their author names (use JOIN).
SELECT b.book_id,b.title,a.name  
FROM Books b 
INNER JOIN authors a 
on b.author_id=a.author_id;

#Find the total amount spent by each customer (use GROUP BY).
SELECT c.customer_id,c.name,SUM(o.total_amount)AS total_spent
FROM orders o 
JOIN customers c 
ON o.customer_id= c.customer_id
GROUP BY c.customer_id, c.name;


#List all customers who have purchased books written by Dan Brown.
SELECT b.book_id,c.name ,a.name AS author_name
FROM customers c
JOIN orders o
ON c.customer_id=o.customer_id
join Books b
ON b.book_id=b.book_id
JOIN authors a
ON b.author_id=a.author_id 
WHERE a.name='Dan Brown'; 


#Display the most expensive book in each genre.
SELECT title, price 
FROM Books 
ORDER BY price DESC LIMIT 1;


#Retrieve all orders along with customer names and the number of books in each order.

SELECT o.order_id,c.name,SUM(d.quantity) AS total
FROM orders o 
JOIN customers c 
ON o.customer_id= c.customer_id
JOIN order_detail d 
ON o.order_id= d.order_id
GROUP BY o.order_id, c.name , d.quantity 
ORDER BY order_id ASC;



#Show the names of books that were never ordered.

SELECT o.order_id,b.title,b.book_id
FROM order_detail d
JOIN orders o
ON d.order_id=o.order_id
JOIN Books b
ON b.book_id=d.book_id
WHERE d.quantity IS NULL;




SELECT*FROM books WHERE 
#Find the total number of books sold for each author.

SELECT a.author_id,a.name,SUM(d.quantity) AS total_books
FROM Books b 
JOIN authors a 
ON b.author_id= a.author_id
JOIN order_detail d 
ON b.book_id= d.book_id
GROUP BY b.author_id, a.name , d.quantity;



#List customers who placed more than 1 order.

SELECT COUNT( o.order_id) AS totalorder,c.name,c.customer_id
FROM customers c
JOIN orders o 
ON c.customer_id= o.customer_id
JOIN order_detail d
ON o.order_id= d.order_id
GROUP BY c.name ,c.customer_id
HAVING totalorder >1;

# Get the average price of books published after the year 2010.

SELECT published_year , AVG(price) , title, book_id
FROM Books 
GROUP BY price, book_id
HAVING (published_year) >'2010';





#####Advanced level#####

#Find the top 3 best-selling books based on total quantity sold.

SELECT b.title, SUM(d.quantity) AS total
FROM Books b
JOIN order_detail d
ON b.book_id=d.book_id 
GROUP BY b.title , d.quantity , b.book_id
ORDER BY SUM(d.quantity) DESC LIMIT 3;



#Show the author who earned the highest revenue from book sales.

SELECT d.order_id, b.price,b.author_id,(SUM(d.quantity) * b.price) 
FROM authors a
JOIN books b
ON a.author_id=b.author_id
JOIN order_detail d
ON b.book_id=d.book_id
JOIN orders o
ON d.order_id=o.order_id
GROUP BY a.name,(SUM(d.quantity)*b.price) 
ORDER BY (SUM(d.quantity)*b.price) DESC LIMIT 1 ;



# Create a view to display monthly sales (month, year, total revenue).

CREATE VIEW Monthly_Sales_Summary AS
SELECT 
    YEAR(STR_TO_DATE(order_date, '%Y-%m-%d')) AS Sales_Year,
    MONTH(STR_TO_DATE(order_date, '%Y-%m-%d')) AS Sales_Month,
    SUM(total_amount) AS Total_Revenue
FROM orders
GROUP BY 
    YEAR(STR_TO_DATE(order_date, '%Y-%m-%d')),
    MONTH(STR_TO_DATE(order_date, '%Y-%m-%d'))
ORDER BY 
    Sales_Year,
    Sales_Month;

SELECT * FROM Monthly_Sales_Summary;



#Write a query to display customers who spent more than ₹1500 in total.

SELECT c.customer_id,
       c.name,
       SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
HAVING SUM(o.total_amount) > 1500;

#Find all customers who bought at least one Fantasy genre book.

SELECT DISTINCT c.customer_id,
       c.name
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN order_detail d
ON o.order_id = d.order_id
JOIN Books b
ON d.book_id = b.book_id
WHERE b.genre = 'Fantasy';



#Rank books within each genre by their price (use RANK() or DENSE_RANK()).

SELECT book_id, title, genre, price,
    RANK() 
    OVER (
        PARTITION BY genre
        ORDER BY price DESC
    ) AS price_rank
FROM Books;



#Write a query to display the second most expensive book.

SELECT o.order_id,b.title,b.price
FROM orders o 
JOIN customers c 
ON o.customer_id= c.customer_id
JOIN order_detail d 
ON o.order_id= d.order_id
JOIN books b
ON d.book_id=b.book_id
GROUP BY o.order_id,b.title, b.price  
ORDER BY price DESC LIMIT 1 OFFSET 1 ;




#Create a query that shows "Customer Name – Book Titles purchased" (group books in a single row if possible).

SELECT c.name AS customer_name,
    GROUP_CONCAT(b.title ORDER BY b.title SEPARATOR ', ') AS books_purchased
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN order_detail d
ON o.order_id = d.order_id
JOIN Books b
ON d.book_id = b.book_id
GROUP BY c.customer_id, c.name;



#Update the price of all books published before 2010 by reducing 10%.

UPDATE Books
SET price = price * 0.90
WHERE published_year < 2010;


#Delete all orders placed before July 2023.

DELETE FROM order_detail
WHERE order_id IN (
    SELECT order_id
    FROM orders
    WHERE STR_TO_DATE(order_date, '%Y-%m-%d') < '2023-07-01'
);

DELETE FROM orders
WHERE STR_TO_DATE(order_date, '%Y-%m-%d') < '2023-07-01';
