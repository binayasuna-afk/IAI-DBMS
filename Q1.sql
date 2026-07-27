
CREATE DATABASE IF NOT EXISTS AIA_dbms;
USE AIA_dbms;

CREATE TABLE customers (
    customer_id VARCHAR(36) PRIMARY KEY,
    full_name VARCHAR(100),
    age INT,
    gender VARCHAR(20),
    email VARCHAR(150),
    phone VARCHAR(30),
    street_address VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(100),
    zip_code VARCHAR(50),
    registration_date DATE,
    preferred_channel VARCHAR(30)
);

CREATE TABLE transactions (
    transaction_id VARCHAR(36) PRIMARY KEY,
    customer_id VARCHAR(36),
    product_name VARCHAR(150),
    product_category VARCHAR(80),
    quantity INT,
    price DECIMAL(10,2),
    transaction_date DATE,
    store_location VARCHAR(100),
    payment_method VARCHAR(50),
    discount_applied INT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);


CREATE TABLE interactions (
    interaction_id VARCHAR(36) PRIMARY KEY,
    customer_id VARCHAR(36),
    channel VARCHAR(50),
    interaction_type VARCHAR(50),
    interaction_date DATETIME,
    duration INT,
    page_or_product VARCHAR(150),
    session_id VARCHAR(100),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);


CREATE TABLE campaigns (
    campaign_id VARCHAR(36) PRIMARY KEY,
    campaign_name VARCHAR(150),
    campaign_type VARCHAR(50),
    start_date DATE,
    end_date DATE,
    target_segment VARCHAR(100),
    budget DECIMAL(12,2),
    impressions INT,
    clicks INT,
    conversions INT,
    conversion_rate DECIMAL(5,4),
    roi DECIMAL(8,2)
);


CREATE TABLE customer_reviews_complete (
    review_id VARCHAR(36) PRIMARY KEY,
    customer_id VARCHAR(36),
    product_name VARCHAR(150),
    product_category VARCHAR(80),
    full_name VARCHAR(100),
    transaction_date DATE,
    review_date DATE,
    rating INT,
    review_title VARCHAR(255),
    review_text TEXT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE support_tickets (
    ticket_id VARCHAR(36) PRIMARY KEY,
    customer_id VARCHAR(36),
    issue_category VARCHAR(80),
    priority VARCHAR(20),
    submission_date DATETIME,
    resolution_date DATETIME,
    resolution_status VARCHAR(30),
    resolution_time_hours INT,
    customer_satisfaction_score INT,
    notes TEXT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);


SELECT * FROM customers;
SELECT * FROM transactions;
SELECT * FROM interactions;
SELECT * FROM campaigns;
SELECT * FROM customer_reviews_complete;
SELECT * FROM support_tickets;