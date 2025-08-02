-- Authors table
CREATE TABLE authors (
    author_id INT PRIMARY KEY,
    name VARCHAR(100)
);

-- Books table
CREATE TABLE books (
    book_id INT PRIMARY KEY,
    title VARCHAR(150),
    genre VARCHAR(50),
    price DECIMAL(10, 2),
    author_id INT,
    format VARCHAR(20), -- e.g., 'Physical' or 'eBook'
    FOREIGN KEY (author_id) REFERENCES authors(author_id)
);

-- Customers table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100)
);

-- Orders table
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    book_id INT,
    customer_id INT,
    quantity INT,
    order_date DATE,
    FOREIGN KEY (book_id) REFERENCES books(book_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
SELECT title, genre, price
FROM books
WHERE genre = 'Science Fiction';
SELECT b.title, a.name AS author_name, o.quantity, o.order_date
FROM books b
JOIN authors a ON b.author_id = a.author_id
JOIN orders o ON b.book_id = o.book_id;
SELECT a.name AS author_name,
       SUM(o.quantity * b.price) AS total_sales,
       AVG(o.quantity * b.price) AS avg_sales
FROM authors a
JOIN books b ON a.author_id = b.author_id
JOIN orders o ON b.book_id = o.book_id
GROUP BY a.name;
SELECT DISTINCT title
FROM books;
SELECT * 
FROM orders
WHERE order_date BETWEEN '2025-01-01' AND '2025-06-30';
SELECT title 
FROM books 
WHERE book_id NOT IN (
    SELECT DISTINCT book_id 
    FROM orders
);
SELECT b.title,
       SUM(o.quantity) AS total_sold,
       CASE 
           WHEN SUM(o.quantity) >= 100 THEN 'High'
           WHEN SUM(o.quantity) BETWEEN 50 AND 99 THEN 'Medium'
           ELSE 'Low'
       END AS sales_performance
FROM books b
JOIN orders o ON b.book_id = o.book_id
GROUP BY b.title;
SELECT b.title, a.name AS author_name,
       SUM(o.quantity * b.price) AS revenue
FROM books b
JOIN authors a ON b.author_id = a.author_id
JOIN orders o ON b.book_id = o.book_id
GROUP BY b.title, a.name
ORDER BY revenue DESC, a.name ASC;
-- Physical books
SELECT b.title, 'Physical' AS format, SUM(o.quantity) AS total_sold
FROM books b
JOIN orders o ON b.book_id = o.book_id
WHERE b.format = 'Physical'
GROUP BY b.title

UNION

-- eBooks
SELECT b.title, 'eBook' AS format, SUM(o.quantity) AS total_sold
FROM books b
JOIN orders o ON b.book_id = o.book_id
WHERE b.format = 'eBook'
GROUP BY b.title;
