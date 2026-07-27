USE retail_analytics;

-- Enable local file loading
SET GLOBAL local_infile = 1;

-- 1. Customers Table
CREATE TABLE IF NOT EXISTS customers (
    customer_id INT PRIMARY KEY,
    full_name VARCHAR(255),
    email VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(100),
    preferred_channel VARCHAR(100),
    registration_date VARCHAR(100)
);

-- 2. Campaigns Table
CREATE TABLE IF NOT EXISTS campaigns (
    campaign_id INT PRIMARY KEY,
    campaign_name VARCHAR(255),
    channel VARCHAR(100),
    budget DECIMAL(12,2),
    start_date VARCHAR(100),
    end_date VARCHAR(100)
);

-- 3. Transactions Table
CREATE TABLE IF NOT EXISTS transactions (
    transaction_id INT PRIMARY KEY,
    customer_id INT,
    transaction_date VARCHAR(100),
    amount DECIMAL(12,2),
    product_category VARCHAR(255),
    payment_method VARCHAR(100)
);

-- 4. Interactions Table
CREATE TABLE IF NOT EXISTS interactions (
    interaction_id INT PRIMARY KEY,
    customer_id INT,
    interaction_date VARCHAR(100),
    channel VARCHAR(100),
    notes TEXT
);

-- 5. Support Tickets Table
CREATE TABLE IF NOT EXISTS support_tickets (
    ticket_id INT PRIMARY KEY,
    customer_id INT,
    issue_type VARCHAR(255),
    status VARCHAR(100),
    created_at VARCHAR(100),
    resolved_at VARCHAR(100)
);

-- 6. Customer Reviews Complete Table
CREATE TABLE IF NOT EXISTS customer_reviews_complete (
    review_id INT PRIMARY KEY,
    customer_id INT,
    rating INT,
    review_text TEXT,
    review_date VARCHAR(100)
);

-- Q1 (a) Basic Filtering & Ordering
SELECT 
    full_name, 
    email, 
    city, 
    preferred_channel
FROM customers
WHERE state IN ('California', 'Texas')
  AND registration_date > '2023-01-01'
ORDER BY full_name ASC;

USE retail_analytics;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS campaigns;
DROP TABLE IF EXISTS customer_reviews_complete;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS interactions;
DROP TABLE IF EXISTS support_tickets;
DROP TABLE IF EXISTS transactions;
SET FOREIGN_KEY_CHECKS = 1;
-- Q1 (a) Basic Filtering & Ordering
SELECT 
    full_name, 
    email, 
    city, 
    preferred_channel
FROM customers
WHERE state IN ('California', 'Texas')
  AND registration_date > '2023-01-01'
ORDER BY full_name ASC;

