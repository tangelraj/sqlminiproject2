-- Customers table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    registration_date DATE
);

-- Staff table (e.g., waiters)
CREATE TABLE staff (
    staff_id INT PRIMARY KEY,
    name VARCHAR(100),
    role VARCHAR(50)  -- e.g., 'Waiter', 'Chef'
);

-- Menu items table
CREATE TABLE menu_items (
    item_id INT PRIMARY KEY,
    name VARCHAR(100),
    price DECIMAL(6, 2)
);

-- Orders table
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    staff_id INT,
    item_id INT,
    quantity INT,
    order_type VARCHAR(20), -- 'Dine-in' or 'Delivery'
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (staff_id) REFERENCES staff(staff_id),
    FOREIGN KEY (item_id) REFERENCES menu_items(item_id)
);
SELECT o.order_id, c.name AS customer_name, s.name AS waiter_name, mi.name AS item_name,
       o.quantity, mi.price, (o.quantity * mi.price) AS total_amount
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
INNER JOIN staff s ON o.staff_id = s.staff_id
INNER JOIN menu_items mi ON o.item_id = mi.item_id
WHERE s.role = 'Waiter';
SELECT * 
FROM menu_items 
WHERE name LIKE '%Pizza%';
SELECT s.name AS staff_name, COUNT(o.order_id) AS total_orders
FROM orders o
JOIN staff s ON o.staff_id = s.staff_id
GROUP BY s.name;
SELECT c.name AS customer_name, mi.name AS item_name, o.quantity,
       (o.quantity * mi.price) AS total_amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN menu_items mi ON o.item_id = mi.item_id
ORDER BY total_amount DESC, c.name ASC;
SELECT c.name AS customer_name, COUNT(o.order_id) AS order_count,
       CASE
           WHEN COUNT(o.order_id) = 1 THEN 'New'
           ELSE 'Returning'
       END AS customer_type
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.name;
SELECT name
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM orders
    GROUP BY customer_id
    HAVING COUNT(order_id) > 5
);
-- Dine-in orders
SELECT order_id, customer_id, item_id, 'Dine-in' AS order_type, order_date
FROM orders
WHERE order_type = 'Dine-in'

UNION

-- Delivery orders
SELECT order_id, customer_id, item_id, 'Delivery', order_date
FROM orders
WHERE order_type = 'Delivery';
