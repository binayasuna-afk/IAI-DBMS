-- Create Database
CREATE DATABASE IF NOT EXISTS retailanalytics;
USE retailanalytics;

-- ===========================
-- 1. CUSTOMERS TABLE
-- ===========================

CREATE TABLE customers (
    customer_id VARCHAR(50) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    age INT,
    gender VARCHAR(20),
    email VARCHAR(150),
    phone VARCHAR(30),
    street_address VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(100),
    zip_code VARCHAR(20),
    registration_date DATE,
    preferred_channel VARCHAR(30),

    INDEX idx_customer_email(email),
    INDEX idx_customer_city(city),
    INDEX idx_customer_state(state)
);

-- ===========================
-- 2. TRANSACTIONS TABLE
-- ===========================

CREATE TABLE transactions (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id VARCHAR(50),
    product_name VARCHAR(150),
    product_category VARCHAR(80),
    quantity INT,
    price DECIMAL(10,2),
    transaction_date DATE,
    store_location VARCHAR(100),
    payment_method VARCHAR(50),
    discount_applied DECIMAL(5,2),

    CONSTRAINT fk_transaction_customer
    FOREIGN KEY(customer_id)
    REFERENCES customers(customer_id),

    INDEX idx_transaction_customer(customer_id),
    INDEX idx_transaction_date(transaction_date),
    INDEX idx_store(store_location)
);

-- ===========================
-- 3. INTERACTIONS TABLE
-- ===========================

CREATE TABLE interactions (

    interaction_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id VARCHAR(50),
    channel VARCHAR(50),
    interaction_type VARCHAR(50),
    interaction_date DATETIME,
    duration DECIMAL(8,2),
    page_or_product VARCHAR(150),
    session_id VARCHAR(100),

    CONSTRAINT fk_interaction_customer
    FOREIGN KEY(customer_id)
    REFERENCES customers(customer_id),

    INDEX idx_interaction_customer(customer_id),
    INDEX idx_channel(channel),
    INDEX idx_session(session_id)
);

-- ===========================
-- 4. CAMPAIGNS TABLE
-- ===========================

CREATE TABLE campaigns (

    campaign_id INT AUTO_INCREMENT PRIMARY KEY,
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
    roi DECIMAL(8,2),

    INDEX idx_campaign_name(campaign_name),
    INDEX idx_campaign_type(campaign_type)
);

-- ===========================
-- 5. CUSTOMER REVIEWS TABLE
-- ===========================

CREATE TABLE customer_reviews_complete (

    review_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id VARCHAR(50),
    product_name VARCHAR(150),
    product_category VARCHAR(80),
    full_name VARCHAR(100),
    transaction_date DATE,
    review_date DATE,
    rating INT,
    review_title VARCHAR(255),
    review_text TEXT,

    CONSTRAINT fk_review_customer
    FOREIGN KEY(customer_id)
    REFERENCES customers(customer_id),

    INDEX idx_review_customer(customer_id),
    INDEX idx_rating(rating)
);

-- ===========================
-- 6. SUPPORT TICKETS TABLE
-- ===========================

CREATE TABLE support_tickets (

    ticket_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id VARCHAR(50),
    issue_category VARCHAR(80),
    priority VARCHAR(20),
    submission_date DATETIME,
    resolution_date DATETIME,
    resolution_status VARCHAR(30),
    resolution_time_hours DECIMAL(8,2),
    customer_satisfaction_score DECIMAL(3,2),
    notes TEXT,

    CONSTRAINT fk_ticket_customer
    FOREIGN KEY(customer_id)
    REFERENCES customers(customer_id),

    INDEX idx_ticket_customer(customer_id),
    INDEX idx_priority(priority),
    INDEX idx_status(resolution_status)
);

-- Show Tables
SHOW TABLES;