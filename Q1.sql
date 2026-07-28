
CREATE DATABASE IF NOT EXISTS retail_analytics;
USE retail_analytics;

DROP TABLE IF EXISTS customer_reviews_complete;
DROP TABLE IF EXISTS support_tickets;
DROP TABLE IF EXISTS interactions;
DROP TABLE IF EXISTS transactions;
DROP TABLE IF EXISTS campaigns;
DROP TABLE IF EXISTS customers;


CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    email VARCHAR(150) NOT NULL,
    address VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(100),
    zip_code VARCHAR(20),
    country VARCHAR(100),
    preferred_channel VARCHAR(50),
    registration_date DATE
);


CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY,
    customer_id INT,
    transaction_date DATETIME,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10, 2),
    total_amount DECIMAL(10, 2),
    store_location VARCHAR(100),
    payment_method VARCHAR(50),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE
);

CREATE TABLE interactions (
    interaction_id INT PRIMARY KEY,
    customer_id INT,
    interaction_date DATETIME,
    interaction_type VARCHAR(50),
    channel VARCHAR(50),
    session_duration_seconds INT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE
);


CREATE TABLE campaigns (
    campaign_id INT PRIMARY KEY,
    campaign_name VARCHAR(150),
    budget DECIMAL(12, 2),
    impressions INT,
    clicks INT,
    conversions INT
);


CREATE TABLE customer_reviews_complete (
    review_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    rating INT,
    review_text TEXT,
    review_date DATETIME,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE
);


CREATE TABLE support_tickets (
    ticket_id INT PRIMARY KEY,
    customer_id INT,
    issue_category VARCHAR(100),
    priority VARCHAR(20),
    status VARCHAR(20),
    resolution_time_hours DECIMAL(6, 2),
    customer_satisfaction_score DECIMAL(3, 2),
    created_at DATETIME,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE
);