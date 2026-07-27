-- Q1: Create all tables and load the data into the local MySQL database

CREATE DATABASE IF NOT EXISTS retail_analytics;
USE retail_analytics;

SET SESSION sql_mode = '';

DROP TABLE IF EXISTS support_tickets;
DROP TABLE IF EXISTS customer_reviews_complete;
DROP TABLE IF EXISTS interactions;
DROP TABLE IF EXISTS transactions;
DROP TABLE IF EXISTS campaigns;
DROP TABLE IF EXISTS customers;


CREATE TABLE customers (
    customer_id        VARCHAR(50) PRIMARY KEY,
    full_name          VARCHAR(100),
    age                INT,
    gender             VARCHAR(20),
    email               VARCHAR(150),
    phone              VARCHAR(30),
    street_address     VARCHAR(255),
    city               VARCHAR(100),
    state              VARCHAR(100),
    zip_code           VARCHAR(20),
    registration_date  DATE,
    preferred_channel  VARCHAR(30)
);


CREATE TABLE transactions (
    transaction_id     VARCHAR(50) PRIMARY KEY,
    customer_id        VARCHAR(50),
    product_name       VARCHAR(150),
    product_category   VARCHAR(80),
    quantity           INT,
    price              DECIMAL(10,2),
    transaction_date   DATE,
    store_location     VARCHAR(100),
    payment_method     VARCHAR(50),
    discount_applied   DECIMAL(5,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);


CREATE TABLE interactions (
    interaction_id     VARCHAR(50) PRIMARY KEY,
    customer_id        VARCHAR(50),
    channel            VARCHAR(50),
    interaction_type   VARCHAR(50),
    interaction_date   DATETIME,
    duration           DECIMAL(8,2),
    page_or_product    VARCHAR(150),
    session_id         VARCHAR(100),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);


CREATE TABLE campaigns (
    campaign_id        VARCHAR(50) PRIMARY KEY,
    campaign_name      VARCHAR(150),
    campaign_type      VARCHAR(50),
    start_date         DATE,
    end_date           DATE,
    target_segment     VARCHAR(100),
    budget             DECIMAL(12,2),
    impressions        INT,
    clicks             INT,
    conversions        INT,
    conversion_rate    DECIMAL(6,2),
    roi                DECIMAL(10,2)
);


CREATE TABLE customer_reviews_complete (
    review_id          VARCHAR(20) PRIMARY KEY,
    customer_id        VARCHAR(50),
    product_name       VARCHAR(150),
    product_category   VARCHAR(80),
    full_name          VARCHAR(100),
    transaction_date   DATE,
    review_date        DATE,
    rating             INT,
    review_title       VARCHAR(255),
    review_text        TEXT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);


CREATE TABLE support_tickets (
    ticket_id                   VARCHAR(50) PRIMARY KEY,
    customer_id                 VARCHAR(50),
    issue_category               VARCHAR(80),
    priority                     VARCHAR(20),
    submission_date              DATETIME,
    resolution_date              DATETIME,
    resolution_status            VARCHAR(30),
    resolution_time_hours        DECIMAL(8,2),
    customer_satisfaction_score  DECIMAL(3,2),
    notes                        TEXT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);


LOAD DATA LOCAL INFILE 'C:/TAE-I/dataset/customers.csv'
INTO TABLE customers
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(customer_id, full_name, age, gender, email, phone, street_address,
 city, state, zip_code, registration_date, preferred_channel);

LOAD DATA LOCAL INFILE 'C:/TAE-I/dataset/transactions.csv'
INTO TABLE transactions
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(transaction_id, customer_id, product_name, product_category, quantity,
 price, transaction_date, store_location, payment_method, discount_applied);

LOAD DATA LOCAL INFILE 'C:/TAE-I/dataset/interactions.csv'
INTO TABLE interactions
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(interaction_id, customer_id, channel, interaction_type, interaction_date,
 duration, page_or_product, session_id);

LOAD DATA LOCAL INFILE 'C:/TAE-I/dataset/campaigns.csv'
INTO TABLE campaigns
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(campaign_id, campaign_name, campaign_type, start_date, end_date,
 target_segment, budget, impressions, clicks, conversions,
 conversion_rate, roi);

LOAD DATA LOCAL INFILE 'C:/TAE-I/dataset/customer_reviews_complete.csv'
INTO TABLE customer_reviews_complete
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(review_id, customer_id, product_name, product_category, full_name,
 transaction_date, review_date, rating, review_title, review_text);

LOAD DATA LOCAL INFILE 'C:/TAE-I/dataset/support_tickets.csv'
INTO TABLE support_tickets
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(ticket_id, customer_id, issue_category, priority, submission_date,
 resolution_date, resolution_status, resolution_time_hours,
 customer_satisfaction_score, notes);

SELECT 'customers' AS table_name, COUNT(*) AS row_count FROM customers
UNION ALL
SELECT 'transactions', COUNT(*) FROM transactions
UNION ALL
SELECT 'interactions', COUNT(*) FROM interactions
UNION ALL
SELECT 'campaigns', COUNT(*) FROM campaigns
UNION ALL
SELECT 'customer_reviews_complete', COUNT(*) FROM customer_reviews_complete
UNION ALL
SELECT 'support_tickets', COUNT(*) FROM support_tickets;