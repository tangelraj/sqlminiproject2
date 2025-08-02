-- Customers table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100)
);

-- Accounts table
CREATE TABLE accounts (
    account_id INT PRIMARY KEY,
    customer_id INT,
    account_type VARCHAR(20),  -- 'Savings' or 'Current'
    balance DECIMAL(12, 2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- Transactions table
CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY,
    account_id INT,
    transaction_date DATE,
    amount DECIMAL(12, 2),
    type VARCHAR(10), -- 'Deposit' or 'Withdrawal'
    FOREIGN KEY (account_id) REFERENCES accounts(account_id)
);
SELECT a.account_id, a.account_type, a.balance
FROM accounts a
LEFT JOIN transactions t ON a.account_id = t.account_id
WHERE t.transaction_id IS NULL;
SELECT c.name AS customer_name, a.account_id, a.account_type, a.balance
FROM accounts a
INNER JOIN customers c ON a.customer_id = c.customer_id;
SELECT c.name AS customer_name, SUM(t.amount) AS total_deposits
FROM customers c
JOIN accounts a ON c.customer_id = a.customer_id
JOIN transactions t ON a.account_id = t.account_id
WHERE t.type = 'Deposit'
GROUP BY c.name;
SELECT c.name AS customer_name, a.account_id, a.balance,
       CASE
           WHEN a.balance >= 100000 THEN 'Low Risk'
           WHEN a.balance BETWEEN 50000 AND 99999 THEN 'Medium Risk'
           ELSE 'High Risk'
       END AS risk_level
FROM accounts a
JOIN customers c ON a.customer_id = c.customer_id;
SELECT daily_changes.account_id, daily_changes.transaction_date,
       SUM(daily_changes.change_amount) AS net_change
FROM (
    SELECT account_id, transaction_date,
           CASE 
               WHEN type = 'Deposit' THEN amount
               WHEN type = 'Withdrawal' THEN -amount
               ELSE 0
           END AS change_amount
    FROM transactions
) AS daily_changes
GROUP BY daily_changes.account_id, daily_changes.transaction_date;
-- Savings account statements
SELECT c.name AS customer_name, a.account_type, t.transaction_date, t.amount, t.type
FROM transactions t
JOIN accounts a ON t.account_id = a.account_id
JOIN customers c ON a.customer_id = c.customer_id
WHERE a.account_type = 'Savings'

UNION ALL

-- Current account statements
SELECT c.name, a.account_type, t.transaction_date, t.amount, t.type
FROM transactions t
JOIN accounts a ON t.account_id = a.account_id
JOIN customers c ON a.customer_id = c.customer_id
WHERE a.account_type = 'Current';
