
CREATE DATABASE IF NOT EXISTS retail_analytics;
USE retail_analytics;


CREATE TABLE IF NOT EXISTS customers (
    customer_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    preferred_channel VARCHAR(50),
    registration_date DATE
);

CREATE TABLE IF NOT EXISTS transactions (
    transaction_id INT PRIMARY KEY,
    customer_id INT,
    product_bought VARCHAR(100),
    quantity INT,
    unit_price DECIMAL(10, 2),
    total_amount DECIMAL(10, 2),
    store_location VARCHAR(50),
    payment_method VARCHAR(50),
    transaction_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE IF NOT EXISTS interactions (
    interaction_id INT PRIMARY KEY,
    customer_id INT,
    activity_type VARCHAR(50),
    product_viewed VARCHAR(100),
    session_duration_minutes INT,
    channel_used VARCHAR(50),
    interaction_timestamp DATETIME,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE IF NOT EXISTS campaigns (
    campaign_id INT PRIMARY KEY,
    campaign_name VARCHAR(100),
    budget DECIMAL(12, 2),
    impressions INT,
    clicks INT,
    conversions INT
);

CREATE TABLE IF NOT EXISTS customer_reviews_complete (
    review_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    star_rating INT,
    review_text TEXT,
    review_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE IF NOT EXISTS support_tickets (
    ticket_id INT PRIMARY KEY,
    customer_id INT,
    issue_category VARCHAR(50),
    priority VARCHAR(20),
    resolution_status VARCHAR(20),
    resolution_time_hours DECIMAL(6, 2),
    customer_satisfaction_score INT,
    created_at DATETIME,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);