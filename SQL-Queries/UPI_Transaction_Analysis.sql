CREATE DATABASE UPI_Transaction_Analysis;

USE UPI_Transaction_Analysis;

-- Check table structure
SHOW COLUMNS FROM upi_transactions;

-- Total number of transactions
SELECT COUNT(*) AS total_transactions
FROM upi_transactions;

-- Total and average transaction amount
SELECT
    ROUND(SUM(amount), 2) AS total_transaction_amount,
    ROUND(AVG(amount), 2) AS average_transaction_amount
FROM upi_transactions;

-- Successful and failed transactions
SELECT
    transaction_status,
    COUNT(*) AS total_transactions
FROM upi_transactions
GROUP BY transaction_status
ORDER BY total_transactions DESC;

-- Transaction type analysis
SELECT
    transaction_type,
    COUNT(*) AS total_transactions,
    ROUND(SUM(amount), 2) AS total_amount,
    ROUND(AVG(amount), 2) AS average_amount
FROM upi_transactions
GROUP BY transaction_type
ORDER BY total_transactions DESC;
