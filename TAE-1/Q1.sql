-- customer database 
CREATE DATABASE retail_customer_analytics;
USE retail_customer_analytics;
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
    preferred_channel VARCHAR(30)
);
SHOW CREATE TABLE customers;

-- transactions database 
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

    CONSTRAINT fk_transactions_customer
    FOREIGN KEY(customer_id)
    REFERENCES customers(customer_id)
);

CREATE INDEX idx_transaction_customer
ON transactions(customer_id);

CREATE INDEX idx_store_location
ON transactions(store_location);

-- interactions database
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
    REFERENCES customers(customer_id)
);

CREATE INDEX idx_interaction_customer
ON interactions(customer_id);

CREATE INDEX idx_interaction_type
ON interactions(interaction_type);

-- campaigns database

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
    roi DECIMAL(8,2)
);

-- CUSTOMER REVIEWS TABLE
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
    CONSTRAINT fk_reviews_customer
    FOREIGN KEY(customer_id)
    REFERENCES customers(customer_id)
);

CREATE INDEX idx_review_customer
ON customer_reviews_complete(customer_id);

-- SUPPORT TICKETS TABLE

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
    REFERENCES customers(customer_id)
);

CREATE INDEX idx_ticket_customer
ON support_tickets(customer_id);

CREATE INDEX idx_ticket_priority
ON support_tickets(priority);

-- LOAD CSV FILES
LOAD DATA INFILE 'D:\Engineering material\3 year\DBMS\TAE-1\archive\customers.csv'
INTO TABLE customers
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA INFILE 'D:\Engineering material\3 year\DBMS\TAE-1\archive\transactions.csv'
INTO TABLE transactions
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(customer_id,product_name,product_category,quantity,price,
transaction_date,store_location,payment_method,discount_applied);

LOAD DATA INFILE 'D:\Engineering material\3 year\DBMS\TAE-1\archive\interactions.csv'
INTO TABLE interactions
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(customer_id,channel,interaction_type,interaction_date,duration,
page_or_product,session_id);

LOAD DATA INFILE 'D:\Engineering material\3 year\DBMS\TAE-1\archive\campaigns.csv'
INTO TABLE campaigns
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(campaign_name,campaign_type,start_date,end_date,target_segment,
budget,impressions,clicks,conversions,conversion_rate,roi);

LOAD DATA INFILE 'D:\Engineering material\3 year\DBMS\TAE-1\archive\customer_reviews_complete.csv'
INTO TABLE customer_reviews_complete
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(customer_id,product_name,product_category,full_name,
transaction_date,review_date,rating,review_title,review_text);

LOAD DATA INFILE 'D:\Engineering material\3 year\DBMS\TAE-1\archive\support_tickets.csv'
INTO TABLE support_tickets
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(customer_id,issue_category,priority,submission_date,
resolution_date,resolution_status,resolution_time_hours,
customer_satisfaction_score,notes);

