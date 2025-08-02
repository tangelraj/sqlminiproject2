-- Departments table
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    name VARCHAR(100)
);

-- Employees table
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    name VARCHAR(100),
    manager_id INT,  -- Self-reference
    department_id INT,
    FOREIGN KEY (manager_id) REFERENCES employees(employee_id),
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

-- Reviews table
CREATE TABLE reviews (
    review_id INT PRIMARY KEY,
    employee_id INT,
    review_date DATE,
    score DECIMAL(5,2),  -- e.g., 0.00 to 100.00
    comments TEXT,
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);
SELECT e.name AS employee_name,
       m.name AS manager_name
FROM employees e
LEFT JOIN employees m ON e.manager_id = m.employee_id;
SELECT r.review_id, e.name AS employee_name, r.review_date, r.score,
       ROW_NUMBER() OVER (PARTITION BY e.employee_id ORDER BY r.review_date DESC) AS review_rank
FROM reviews r
JOIN employees e ON r.employee_id = e.employee_id;
SELECT d.name AS department_name,
       AVG(r.score) AS average_score
FROM reviews r
JOIN employees e ON r.employee_id = e.employee_id
JOIN departments d ON e.department_id = d.department_id
GROUP BY d.name;
SELECT e.name AS employee_name, r.score,
       CASE
           WHEN r.score >= 85 THEN 'Excellent'
           WHEN r.score >= 70 THEN 'Good'
           ELSE 'Average'
       END AS rating
FROM reviews r
JOIN employees e ON r.employee_id = e.employee_id;
SELECT r.*
FROM reviews r
WHERE r.score IS NOT NULL;
SELECT e.employee_id, e.name,
       (SELECT r2.score
        FROM reviews r2
        WHERE r2.employee_id = e.employee_id
        ORDER BY r2.review_date DESC
        LIMIT 1) AS latest_score
FROM employees e;
SELECT e.name AS employee_name, d.name AS department_name, r.score
FROM reviews r
JOIN employees e ON r.employee_id = e.employee_id
JOIN departments d ON e.department_id = d.department_id
ORDER BY r.score DESC, d.name ASC;
