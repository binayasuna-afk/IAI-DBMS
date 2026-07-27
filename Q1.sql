DROP DATABASE IF EXISTS retail_analytics;
CREATE DATABASE retail_analytics CHARACTER SET utf8mb4;
USE retail_analytics;

CREATE TABLE customers (
    customer_id         VARCHAR(50)   NOT NULL,
    full_name            VARCHAR(100),
    age                   INT,
    gender                VARCHAR(20),
    email                 VARCHAR(150),
    phone                 VARCHAR(30),
    street_address       VARCHAR(255),
    city                  VARCHAR(100),
    state                 VARCHAR(100),
    zip_code              VARCHAR(20),
    registration_date    DATE,
    preferred_channel    VARCHAR(30),
    PRIMARY KEY (customer_id),
    INDEX idx_customers_state (state),
    INDEX idx_customers_city (city),
    INDEX idx_customers_pref_channel (preferred_channel)
) ENGINE = InnoDB;

CREATE TABLE transactions (
    transaction_id       VARCHAR(50)   NOT NULL,
    customer_id           VARCHAR(50),
    product_name          VARCHAR(150),
    product_category      VARCHAR(80),
    quantity               INT,
    price                   DECIMAL(10,2),
    transaction_date      DATE,
    store_location         VARCHAR(100),
    payment_method         VARCHAR(50),
    discount_applied       DECIMAL(5,2),
    PRIMARY KEY (transaction_id),
    INDEX idx_transactions_customer (customer_id),
    INDEX idx_transactions_date (transaction_date),
    INDEX idx_transactions_store (store_location),
    CONSTRAINT fk_transactions_customer
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
        ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE = InnoDB;

CREATE TABLE interactions (
    interaction_id        VARCHAR(50)   NOT NULL,
    customer_id            VARCHAR(50),
    channel                 VARCHAR(50),
    interaction_type        VARCHAR(50),
    interaction_date       DATETIME,
    duration                 DECIMAL(8,2),
    page_or_product          VARCHAR(150),
    session_id               VARCHAR(100),
    PRIMARY KEY (interaction_id),
    INDEX idx_interactions_customer (customer_id),
    INDEX idx_interactions_type (interaction_type),
    INDEX idx_interactions_date (interaction_date),
    CONSTRAINT fk_interactions_customer
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
        ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE = InnoDB;

CREATE TABLE campaigns (
    campaign_id      VARCHAR(50)   NOT NULL,
    campaign_name     VARCHAR(150),
    campaign_type      VARCHAR(50),
    start_date          DATE,
    end_date             DATE,
    target_segment       VARCHAR(100),
    budget                DECIMAL(12,2),
    impressions           INT,
    clicks                 INT,
    conversions            INT,
    conversion_rate        DECIMAL(6,4),
    roi                     DECIMAL(8,2),
    PRIMARY KEY (campaign_id),
    INDEX idx_campaigns_type (campaign_type),
    INDEX idx_campaigns_segment (target_segment)
) ENGINE = InnoDB;

CREATE TABLE customer_reviews_complete (
    review_id           VARCHAR(20)   NOT NULL,
    customer_id          VARCHAR(50),
    product_name          VARCHAR(150),
    product_category      VARCHAR(80),
    full_name              VARCHAR(100),
    transaction_date       DATE,
    review_date             DATE,
    rating                   INT,
    review_title             VARCHAR(255),
    review_text               TEXT,
    PRIMARY KEY (review_id),
    INDEX idx_reviews_customer (customer_id),
    INDEX idx_reviews_rating (rating),
    CONSTRAINT fk_reviews_customer
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
        ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE = InnoDB;

CREATE TABLE support_tickets (
    ticket_id                     VARCHAR(50)   NOT NULL,
    customer_id                    VARCHAR(50),
    issue_category                  VARCHAR(80),
    priority                          VARCHAR(20),
    submission_date                  DATETIME,
    resolution_date                   DATETIME,
    resolution_status                  VARCHAR(30),
    resolution_time_hours              DECIMAL(8,2),
    customer_satisfaction_score        DECIMAL(3,2),
    notes                                TEXT,
    PRIMARY KEY (ticket_id),
    INDEX idx_tickets_customer (customer_id),
    INDEX idx_tickets_category (issue_category),
    INDEX idx_tickets_priority_status (priority, resolution_status),
    CONSTRAINT fk_tickets_customer
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
        ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE = InnoDB;

SET FOREIGN_KEY_CHECKS = 0;

LOAD DATA INFILE '/var/lib/mysql-files/customers.csv'
INTO TABLE customers
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(customer_id, @full_name, @age, @gender, @email, @phone, @street_address,
 @city, @state, @zip_code, registration_date, @preferred_channel)
SET full_name = NULLIF(@full_name, ''),
    age = NULLIF(@age, ''),
    gender = NULLIF(@gender, ''),
    email = NULLIF(@email, ''),
    phone = NULLIF(@phone, ''),
    street_address = NULLIF(@street_address, ''),
    city = NULLIF(@city, ''),
    state = NULLIF(@state, ''),
    zip_code = NULLIF(@zip_code, ''),
    preferred_channel = NULLIF(@preferred_channel, '');

LOAD DATA INFILE '/var/lib/mysql-files/transactions.csv'
INTO TABLE transactions
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(transaction_id, customer_id, @product_name, @product_category, @quantity,
 @price, transaction_date, @store_location, @payment_method, @discount_applied)
SET product_name = NULLIF(@product_name, ''),
    product_category = NULLIF(@product_category, ''),
    quantity = NULLIF(@quantity, ''),
    price = NULLIF(@price, ''),
    store_location = NULLIF(@store_location, ''),
    payment_method = NULLIF(@payment_method, ''),
    discount_applied = NULLIF(@discount_applied, '');

LOAD DATA INFILE '/var/lib/mysql-files/interactions.csv'
INTO TABLE interactions
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(interaction_id, customer_id, @channel, @interaction_type, @interaction_date,
 @duration, @page_or_product, @session_id)
SET channel = NULLIF(@channel, ''),
    interaction_type = NULLIF(@interaction_type, ''),
    interaction_date = NULLIF(@interaction_date, ''),
    duration = NULLIF(@duration, ''),
    page_or_product = NULLIF(@page_or_product, ''),
    session_id = NULLIF(@session_id, '');

LOAD DATA INFILE '/var/lib/mysql-files/campaigns.csv'
INTO TABLE campaigns
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(campaign_id, @campaign_name, @campaign_type, start_date, end_date,
 @target_segment, @budget, @impressions, @clicks, @conversions,
 @conversion_rate, @roi)
SET campaign_name = NULLIF(@campaign_name, ''),
    campaign_type = NULLIF(@campaign_type, ''),
    target_segment = NULLIF(@target_segment, ''),
    budget = NULLIF(@budget, ''),
    impressions = NULLIF(@impressions, ''),
    clicks = NULLIF(@clicks, ''),
    conversions = NULLIF(@conversions, ''),
    conversion_rate = NULLIF(@conversion_rate, ''),
    roi = NULLIF(@roi, '');

LOAD DATA INFILE '/var/lib/mysql-files/customer_reviews_complete.csv'
INTO TABLE customer_reviews_complete
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(review_id, customer_id, @product_name, @product_category, @full_name,
 @transaction_date, @review_date, @rating, @review_title, @review_text)
SET product_name = NULLIF(@product_name, ''),
    product_category = NULLIF(@product_category, ''),
    full_name = NULLIF(@full_name, ''),
    transaction_date = NULLIF(@transaction_date, ''),
    review_date = NULLIF(@review_date, ''),
    rating = NULLIF(@rating, ''),
    review_title = NULLIF(@review_title, ''),
    review_text = NULLIF(@review_text, '');

LOAD DATA INFILE '/var/lib/mysql-files/support_tickets.csv'
INTO TABLE support_tickets
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(ticket_id, customer_id, @issue_category, @priority, @submission_date,
 @resolution_date, @resolution_status, @resolution_time_hours,
 @customer_satisfaction_score, @notes)
SET issue_category = NULLIF(@issue_category, ''),
    priority = NULLIF(@priority, ''),
    submission_date = NULLIF(@submission_date, ''),
    resolution_date = NULLIF(@resolution_date, ''),
    resolution_status = NULLIF(@resolution_status, ''),
    resolution_time_hours = NULLIF(@resolution_time_hours, ''),
    customer_satisfaction_score = NULLIF(@customer_satisfaction_score, ''),
    notes = NULLIF(@notes, '');

SET FOREIGN_KEY_CHECKS = 1;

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