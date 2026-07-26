DROP DATABASE IF EXISTS retail_customer_analytics;
CREATE DATABASE retail_customer_analytics;
USE retail_customer_analytics;

CREATE TABLE customers (
    customer_id VARCHAR(50) PRIMARY KEY,
    full_name VARCHAR(100),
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

CREATE TABLE transactions (
    transaction_id VARCHAR(50) PRIMARY KEY,
    customer_id VARCHAR(50),
    product_name VARCHAR(150),
    product_category VARCHAR(80),
    quantity INT,
    price DECIMAL(10,2),
    transaction_date DATE,
    store_location VARCHAR(100),
    payment_method VARCHAR(50),
    discount_applied DECIMAL(5,2),
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

CREATE TABLE interactions (
    interaction_id VARCHAR(50) PRIMARY KEY,
    customer_id VARCHAR(50),
    channel VARCHAR(50),
    interaction_type VARCHAR(50),
    interaction_date DATETIME,
    duration DECIMAL(8,2),
    page_or_product VARCHAR(150),
    session_id VARCHAR(100),
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

CREATE TABLE campaigns (
    campaign_id VARCHAR(50) PRIMARY KEY,
    campaign_name VARCHAR(150),
    campaign_type VARCHAR(50),
    start_date DATE,
    end_date DATE,
    target_segment VARCHAR(100),
    budget DECIMAL(12,2),
    impressions INT,
    clicks INT,
    conversions INT,
    conversion_rate DECIMAL(8,4),
    roi DECIMAL(10,2)
);

CREATE TABLE customer_reviews_complete (
    review_id VARCHAR(50) PRIMARY KEY,
    customer_id VARCHAR(50),
    product_name VARCHAR(150),
    product_category VARCHAR(80),
    full_name VARCHAR(100),
    transaction_date DATE,
    review_date DATE,
    rating INT,
    review_title VARCHAR(255),
    review_text TEXT,
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

CREATE TABLE support_tickets (
    ticket_id VARCHAR(50) PRIMARY KEY,
    customer_id VARCHAR(50),
    issue_category VARCHAR(80),
    priority VARCHAR(20),
    submission_date DATETIME,
    resolution_date DATETIME,
    resolution_status VARCHAR(30),
    resolution_time_hours DECIMAL(8,2),
    customer_satisfaction_score DECIMAL(3,2),
    notes TEXT,
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

-- Load customers first because other tables reference customers
LOAD DATA LOCAL INFILE '/workspaces/IAI-DBMS/TAE-1/dataset/customers.csv'
INTO TABLE customers
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    customer_id,
    full_name,
    @age,
    gender,
    email,
    phone,
    street_address,
    city,
    state,
    zip_code,
    @registration_date,
    preferred_channel
)
SET
    age = NULLIF(@age, ''),
    registration_date = NULLIF(@registration_date, ''),
    preferred_channel = NULLIF(TRIM(TRAILING '\r' FROM preferred_channel), '');

-- Load campaigns
LOAD DATA LOCAL INFILE '/workspaces/IAI-DBMS/TAE-1/dataset/campaigns.csv'
INTO TABLE campaigns
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    campaign_id,
    campaign_name,
    campaign_type,
    @start_date,
    @end_date,
    target_segment,
    @budget,
    @impressions,
    @clicks,
    @conversions,
    @conversion_rate,
    @roi
)
SET
    start_date = NULLIF(@start_date, ''),
    end_date = NULLIF(@end_date, ''),
    budget = NULLIF(@budget, ''),
    impressions = NULLIF(@impressions, ''),
    clicks = NULLIF(@clicks, ''),
    conversions = NULLIF(@conversions, ''),
    conversion_rate = NULLIF(@conversion_rate, ''),
    roi = NULLIF(TRIM(TRAILING '\r' FROM @roi), '');

-- Load transactions
LOAD DATA LOCAL INFILE '/workspaces/IAI-DBMS/TAE-1/dataset/transactions.csv'
INTO TABLE transactions
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    transaction_id,
    customer_id,
    product_name,
    product_category,
    @quantity,
    @price,
    @transaction_date,
    store_location,
    payment_method,
    @discount_applied
)
SET
    quantity = NULLIF(@quantity, ''),
    price = NULLIF(@price, ''),
    transaction_date = NULLIF(@transaction_date, ''),
    discount_applied =
        NULLIF(TRIM(TRAILING '\r' FROM @discount_applied), '');

-- Load interactions
LOAD DATA LOCAL INFILE '/workspaces/IAI-DBMS/TAE-1/dataset/interactions.csv'
INTO TABLE interactions
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    interaction_id,
    customer_id,
    channel,
    interaction_type,
    @interaction_date,
    @duration,
    page_or_product,
    @session_id
)
SET
    channel = NULLIF(channel, ''),
    interaction_date = NULLIF(@interaction_date, ''),
    duration = NULLIF(@duration, ''),
    session_id = NULLIF(TRIM(TRAILING '\r' FROM @session_id), '');

-- Load customer reviews
LOAD DATA LOCAL INFILE '/workspaces/IAI-DBMS/TAE-1/dataset/customer_reviews_complete.csv'
INTO TABLE customer_reviews_complete
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    review_id,
    customer_id,
    product_name,
    product_category,
    full_name,
    @transaction_date,
    @review_date,
    @rating,
    review_title,
    @review_text
)
SET
    transaction_date = NULLIF(@transaction_date, ''),
    review_date = NULLIF(@review_date, ''),
    rating = NULLIF(@rating, ''),
    review_text = NULLIF(TRIM(TRAILING '\r' FROM @review_text), '');

-- Load support tickets
LOAD DATA LOCAL INFILE '/workspaces/IAI-DBMS/TAE-1/dataset/support_tickets.csv'
INTO TABLE support_tickets
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    ticket_id,
    customer_id,
    issue_category,
    priority,
    @submission_date,
    @resolution_date,
    resolution_status,
    @resolution_time_hours,
    @customer_satisfaction_score,
    @notes
)
SET
    priority = NULLIF(priority, ''),
    submission_date = NULLIF(@submission_date, ''),
    resolution_date = NULLIF(@resolution_date, ''),
    resolution_status = NULLIF(resolution_status, ''),
    resolution_time_hours = NULLIF(@resolution_time_hours, ''),
    customer_satisfaction_score =
        NULLIF(@customer_satisfaction_score, ''),
    notes = NULLIF(TRIM(TRAILING '\r' FROM @notes), '');

-- Verify imported row counts
SELECT 'customers' AS table_name, COUNT(*) AS total_rows
FROM customers

UNION ALL

SELECT 'transactions', COUNT(*)
FROM transactions

UNION ALL

SELECT 'interactions', COUNT(*)
FROM interactions

UNION ALL

SELECT 'campaigns', COUNT(*)
FROM campaigns

UNION ALL

SELECT 'customer_reviews_complete', COUNT(*)
FROM customer_reviews_complete

UNION ALL

SELECT 'support_tickets', COUNT(*)
FROM support_tickets;