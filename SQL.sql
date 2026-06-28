Drop table IF Exists Books;
CREATE TABLE Books(
Book_ID SERIAL PRIMARY KEY,
Title VARCHAR(100),
Author VARCHAR(100),	
Genre VARCHAR(50),
Published_Year INT,
Price NUMERIC (10,2),	
Stock INT

);
DROP TABLE IF EXISTS Customers;
CREATE TABLE Customers(
Customer_ID SERIAL PRIMARY KEY,
Name VARCHAR(100),
Email VARCHAR(100),
Phone VARCHAR(15),
City VARCHAR(50),
Country VARCHAR(200)

);

DROP TABLE IF EXISTS Orders;
CREATE TABLE Orders(
Order_ID SERIAL PRIMARY KEY,
Customer_ID INT REFERENCES Customers(Customer_ID),
Book_ID INT REFERENCES Books(Book_ID),
Order_Date DATE,
Quantity INT,
Total_Amount NUMERIC(10,2)

);

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;
DROP TABLE Books;
DROP TABLE Custmers;
DROP TABLE orders;

--1. Retrieve all books in the "Fiction" genre.

SELECT * FROM Books
WHERE Genre='Fiction';

--2 Find Books published after the year 1950.

SELECT * FROM Books
WHERE published_year>1950;

--3. List all the customers from Canada.
SELECT * FROM Customers
WHERE Country='Canada';

--4 Show orders placed in november 2023.
SELECT * FROM orders
WHERE order_date BETWEEN '2023-11-01' AND '2023-11-30';

--5. Retrieve the total stock of books available.

SELECT SUM(Stock) AS Total_Stock FROM Books;


SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;

--6. Find the details of the most expensive book.
SELECT * FROM Books
ORDER BY Price DESC LIMIT 1;

--7. Show All the customers who ordered more than 1 quantity of a book.

SELECT * FROM Orders
WHERE quantity>1;

--8. Retrieve all the orders where the total amount exceeds $20.

SELECT * FROM orders
WHERE total_amount>20;

--9. List all Genres available in the books table.
SELECT DISTINCT Genre FROM Books;

--10. Find the Book with the Lowest Stock.
SELECT * FROM Books
ORDER BY stock LIMIT 1;

--11. Calculated the total revenue generated from all orders.
SELECT SUM(total_amount) AS Total_revenue FROM orders;

--12. Retrieve the total number of books sold for each genre.
SELECT b.Genre, SUM(o.Quantity)
FROM orders o
JOIN books b ON o.book_id=b.book_id
GROUP BY b.genre;

--13. Find the average price of books in the "Fantacy" genre.
SElECT AVG(price) AS Avg_price
FROM books
WHERE genre= 'Fantasy';

--14. List Customers who have placed at least 2 orders.
SELECT c.name, c.customer_id, COUNT(o.order_id)
FROM orders o
JOIN customers c ON o.customer_id=c.customer_id
GROUP BY c.name, c.customer_id
HAVING COUNT(o.order_id)>=2;

--15. Find the most frequently ordered book.
SELECT o.book_id, b.title, COUNT(o.order_id) 
FROM orders o
JOIN books b ON o.book_id=b.book_id
GROUP BY o.book_id, b.title
ORDER BY COUNT(o.order_id) DESC LIMIT 1;

--16. Show the top 3 most expensive books of "Fantasy" genre.
SELECT book_id, title, genre, price
FROM Books
WHERE genre='Fantasy'
ORDER BY price DESC LIMIT 3;

--17. Retrieve the total quantity of books sold by each author.
SELECT b.author, SUM(o.quantity)
FROM orders o
JOIN books b ON o.book_id=b.book_id
GROUP BY b.author;

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;

--18. List the cities where customers who spend over $30 are located.

SELECT Distinct c.city, total_amount
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
WHERE o.total_amount>30;

--19 Find the customer who spend most on the order.

SELECT c.name, SUM(o.total_amount)
FROM orders o
JOIN customers c ON c.customer_id=o.customer_id
GROUP BY c.name, o.customer_id
ORDER BY SUM(o.total_amount) DESC LIMIT 1;

--20. Calculate the stock remaining after fullfilling all the orders.
SELECT b.book_id, b.title, b.stock, COALESCE(SUM(o.quantity),0) AS order_quantiy,
 b.stock-COALESCE(SUM(o.quantity),0) AS Remaining_quantity
FROM books b
LEFT JOIN orders o ON o.book_id= b.book_id
GROUP BY b.book_id
ORDER BY b.book_id;


SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;

--21. Display all orders with customer name and book title.
SELECT o.order_id, c.name, b.title, o.quantity
FROM orders o
JOIN customers c ON o.customer_id=c.customer_id
JOIN books b ON b.book_id=o.book_id;

--22 Find customers who have placed at least one order.
SELECT DISTINCT c.name, o.quantity
FROM orders o
JOIN customers c ON o.customer_id=c.customer_id
ORDER BY o.quantity;

--23 Display books that never been orderd.
SELECT b.title, o.order_id, b.book_id FROM books b
LEFT JOIN orders o ON o.book_id=b.book_id
WHERE o.order_id IS NULL;

--24 Find total orders placed by each customr.
SELECT c.name, SUM(order_id)
FROM customers c
LEFT JOIN orders o ON c.customer_id=o.customer_id
GROUP BY c.name;

--25 Find total quantity sold for each book.
SELECT b.title, SUM(o.quantity) AS total_quantity
FROM orders o
JOIN books b ON b.book_id=o.book_id
GROUP BY b.title;

--26 Top 5 selling books.
SELECT b.title, SUM(o.quantity) AS total_sales
FROM orders o
JOIN books b ON o.book_id=b.book_id
GROUP BY b.title
ORDER BY total_sales DESC LIMIT 5;

--27 Revenue generated by each book.
SELECT b.title, SUM(o.total_amount) AS Revenue
FROM orders o
JOIN books b ON o.book_id=b.book_id
GROUP BY b.title;

--28 Total bookstore revenue.
SELECT SUM(total_amount) AS Total_revenue
FROM orders

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;

--29 Books whose total sales exceed 10.
SELECT b.title, SUM(o.quantity) AS total_sales
FROM orders o
JOIN books b ON b.book_id=o.book_id
GROUP BY b.title
HAVING SUM(o.quantity)>10;

--30 Genre having more than 3 books.
SELECT genre, COUNT(*) AS total_books
FROM books
GROUP BY genre
HAVING COUNT(*)>3;

--31. City generating highest revenue
SELECT c.city, SUM(total_amount)
FROM orders o
JOIN customers c ON c.customer_id=o.customer_id
GROUP BY c.city
ORDER BY SUM(total_amount) DESC LIMIT 1;

--32. Most expensive book in each genre.
SELECT DISTINCT ON (genre)
title, genre, price FROM books 
ORDER BY genre, price DESC;

--33. Customers ordering from multiple genre.
SELECT c.name, COUNT(DISTINCT b.genre)
FROM books b
JOIN orders o ON b.book_id=o.book_id
JOIN customers c ON c.customer_id=o.customer_id
GROUP BY c.name
HAVING COUNT(DISTINCT b.genre)>1;

--34. Average price by genre.
SELECT genre, ROUND(AVG(price),2) AS Avg_price
FROM books
GROUP BY genre;

--35 Second highest priced book
SELECT title,price FROM books
ORDER BY price DESC
OFFSET 1 LIMIT 1;

--36 Books with stock lower than average.
SELECT title, stock FROM books
WHERE stock<(SELECT AVG(stock) FROM books);

--37 Customer generating highest revenue.
SELECT c.name, SUM(o.total_amount) AS Revenue
FROM orders o
JOIN Customers c ON o.customer_id=c.customer_id
GROUP BY c.name
ORDER BY Revenue DESC LIMIT 1;

--38 Find monthly revenue.
SELECT EXTRACT(month FROM order_date) AS Month,
EXTRACT(year FROM order_date) AS YEAR, SUM (total_amount) AS revenue
FROM orders
GROUP BY month, year
ORDER BY year,month;




