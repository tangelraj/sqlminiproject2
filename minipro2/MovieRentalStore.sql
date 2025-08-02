-- Genres table
CREATE TABLE genres (
    genre_id INT PRIMARY KEY,
    name VARCHAR(50)
);

-- Movies table
CREATE TABLE movies (
    movie_id INT PRIMARY KEY,
    title VARCHAR(100),
    genre_id INT,
    price DECIMAL(6,2),
    FOREIGN KEY (genre_id) REFERENCES genres(genre_id)
);

-- Customers table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100)
);

-- Rentals table
CREATE TABLE rentals (
    rental_id INT PRIMARY KEY,
    customer_id INT,
    movie_id INT,
    rent_date DATE,
    return_date DATE,
    rental_fee DECIMAL(6,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id)
);

-- Purchases table (for UNION ALL requirement)
CREATE TABLE purchases (
    purchase_id INT PRIMARY KEY,
    customer_id INT,
    movie_id INT,
    purchase_date DATE,
    purchase_amount DECIMAL(6,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id)
);
SELECT m.genre_id, m.title, r.total_rentals
FROM (
    SELECT movie_id, COUNT(*) AS total_rentals
    FROM rentals
    GROUP BY movie_id
) r
JOIN movies m ON r.movie_id = m.movie_id
WHERE (
    SELECT COUNT(*) 
    FROM rentals r2
    JOIN movies m2 ON r2.movie_id = m2.movie_id
    WHERE m2.genre_id = m.genre_id AND 
          r2.movie_id != r.movie_id AND 
          (SELECT COUNT(*) FROM rentals WHERE movie_id = r2.movie_id) > r.total_rentals
) < 3;
SELECT *
FROM movies
WHERE title LIKE '%Avengers%';
SELECT g.name AS genre_name,
       SUM(r.rental_fee) AS total_revenue
FROM rentals r
JOIN movies m ON r.movie_id = m.movie_id
JOIN genres g ON m.genre_id = g.genre_id
GROUP BY g.name;
SELECT r.rental_id, c.name AS customer_name, m.title, r.rent_date
FROM rentals r
JOIN customers c ON r.customer_id = c.customer_id
JOIN movies m ON r.movie_id = m.movie_id
WHERE r.return_date IS NULL;
SELECT r.rental_id, m.title, c.name AS customer_name, r.rent_date, r.return_date,
       CASE 
           WHEN r.return_date IS NULL THEN 'Not Returned'
           WHEN r.return_date > r.rent_date + INTERVAL '7' DAY THEN 'Late Return'
           ELSE 'On Time'
       END AS return_status
FROM rentals r
JOIN movies m ON r.movie_id = m.movie_id
JOIN customers c ON r.customer_id = c.customer_id;
SELECT c.name AS customer_name, m.title, r.rent_date AS transaction_date, r.rental_fee AS amount, 'Rental' AS type
FROM rentals r
JOIN customers c ON r.customer_id = c.customer_id
JOIN movies m ON r.movie_id = m.movie_id

UNION ALL

SELECT c.name, m.title, p.purchase_date, p.purchase_amount, 'Purchase'
FROM purchases p
JOIN customers c ON p.customer_id = c.customer_id
JOIN movies m ON p.movie_id = m.movie_id;
SELECT c.customer_id, c.name, c.email,
       m.title AS movie_title,
       r.rent_date, r.return_date, r.rental_fee
FROM rentals r
JOIN customers c ON r.customer_id = c.customer_id
JOIN movies m ON r.movie_id = m.movie_id;
