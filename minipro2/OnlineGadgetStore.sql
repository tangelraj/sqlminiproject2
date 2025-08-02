-- Categories table
CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    name VARCHAR(50)
);

-- Products table
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    name VARCHAR(100),
    price DECIMAL(10, 2),
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

-- Customers table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    location VARCHAR(100),
    registration_date DATE
);

-- Orders table
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
SELECT DISTINCT location
FROM customers;
SELECT o.order_id, c.name AS customer_name, p.name AS product_name, 
       (o.quantity * p.price) AS total_amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id
WHERE (o.quantity * p.price) BETWEEN 1000 AND 5000;
SELECT name
FROM customers
WHERE customer_id NOT IN (
    SELECT DISTINCT o.customer_id
    SELECT DISTINCT o.customer_id
    FROM orders o
    JOIN products p ON o.product_id = p.product_id
    JOIN categories c ON p.category_id = c.category_id
    WHERE c.name = 'Accessories'
);
SELECT 
    MAX(o.quantity * p.price) AS max_order_value,
    MIN(o.quantity * p.price) AS min_order_value
FROM orders o
JOIN products p ON o.product_id = p.product_id;
SELECT p.product_id, p.name AS product_name, p.price, c.name AS category_name
FROM products p
JOIN categories c ON p.category_id = c.category_id;
SELECT p.name AS product_name, SUM(o.quantity) AS total_sold
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.name
ORDER BY total_sold DESC;
SELECT c.name AS customer_name, SUM(o.quantity * p.price) AS total_spent,
       CASE 
           WHEN SUM(o.quantity * p.price) >= 5000 THEN 'VIP'
           ELSE 'Regular'
       END AS customer_status
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN products p ON o.product_id = p.product_id
GROUP BY c.name;
