-- Q1: Create all tables based on the dataset and load the data
-- Roll No: 71

CREATE DATABASE IF NOT EXISTS retail_customer_analytics;
USE retail_customer_analytics;

CREATE TABLE `customers` (
  `customer_id` varchar(50) NOT NULL,
  `full_name` varchar(100) DEFAULT NULL,
  `age` int DEFAULT NULL,
  `gender` varchar(20) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `street_address` varchar(255) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `state` varchar(100) DEFAULT NULL,
  `zip_code` varchar(20) DEFAULT NULL,
  `registration_date` date DEFAULT NULL,
  `preferred_channel` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`customer_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `transactions` (
  `transaction_id` varchar(50) NOT NULL,
  `customer_id` varchar(50) DEFAULT NULL,
  `product_name` varchar(150) DEFAULT NULL,
  `product_category` varchar(80) DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `transaction_date` date DEFAULT NULL,
  `store_location` varchar(100) DEFAULT NULL,
  `payment_method` varchar(50) DEFAULT NULL,
  `discount_applied` decimal(5,2) DEFAULT NULL,
  PRIMARY KEY (`transaction_id`),
  KEY `customer_id` (`customer_id`),
  CONSTRAINT `transactions_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `interactions` (
  `interaction_id` varchar(50) NOT NULL,
  `customer_id` varchar(50) DEFAULT NULL,
  `channel` varchar(50) DEFAULT NULL,
  `interaction_type` varchar(50) DEFAULT NULL,
  `interaction_date` datetime DEFAULT NULL,
  `duration` decimal(8,2) DEFAULT NULL,
  `page_or_product` varchar(150) DEFAULT NULL,
  `session_id` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`interaction_id`),
  KEY `customer_id` (`customer_id`),
  CONSTRAINT `interactions_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `campaigns` (
  `campaign_id` varchar(50) NOT NULL,
  `campaign_name` varchar(150) DEFAULT NULL,
  `campaign_type` varchar(50) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `target_segment` varchar(100) DEFAULT NULL,
  `budget` decimal(12,2) DEFAULT NULL,
  `impressions` int DEFAULT NULL,
  `clicks` int DEFAULT NULL,
  `conversions` int DEFAULT NULL,
  `conversion_rate` decimal(5,4) DEFAULT NULL,
  `roi` decimal(8,2) DEFAULT NULL,
  PRIMARY KEY (`campaign_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `customer_reviews_complete` (
  `review_id` varchar(50) NOT NULL,
  `customer_id` varchar(50) DEFAULT NULL,
  `product_name` varchar(150) DEFAULT NULL,
  `product_category` varchar(80) DEFAULT NULL,
  `full_name` varchar(100) DEFAULT NULL,
  `transaction_date` date DEFAULT NULL,
  `review_date` date DEFAULT NULL,
  `rating` int DEFAULT NULL,
  `review_title` varchar(255) DEFAULT NULL,
  `review_text` text,
  PRIMARY KEY (`review_id`),
  KEY `customer_id` (`customer_id`),
  CONSTRAINT `customer_reviews_complete_ibfk_1`
    FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `support_tickets` (
  `ticket_id` varchar(50) NOT NULL,
  `customer_id` varchar(50) DEFAULT NULL,
  `issue_category` varchar(80) DEFAULT NULL,
  `priority` varchar(20) DEFAULT NULL,
  `submission_date` datetime DEFAULT NULL,
  `resolution_date` datetime DEFAULT NULL,
  `resolution_status` varchar(30) DEFAULT NULL,
  `resolution_time_hours` decimal(8,2) DEFAULT NULL,
  `customer_satisfaction_score` decimal(3,2) DEFAULT NULL,
  `notes` text,
  PRIMARY KEY (`ticket_id`),
  KEY `customer_id` (`customer_id`),
  CONSTRAINT `support_tickets_ibfk_1`
    FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;



-- Load data into tables

LOAD DATA LOCAL INFILE 'C:/Users/SUJIT/OneDrive/Desktop/IDBMS Assignment/IAI-DBMS/TAE-1/archive/customers.csv'
INTO TABLE customers
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA LOCAL INFILE 'C:/Users/SUJIT/OneDrive/Desktop/IDBMS Assignment/IAI-DBMS/TAE-1/archive/transactions.csv'
INTO TABLE transactions
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA LOCAL INFILE 'C:/Users/SUJIT/OneDrive/Desktop/IDBMS Assignment/IAI-DBMS/TAE-1/archive/interactions.csv'
INTO TABLE interactions
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA LOCAL INFILE 'C:/Users/SUJIT/OneDrive/Desktop/IDBMS Assignment/IAI-DBMS/TAE-1/archive/campaigns.csv'
INTO TABLE campaigns
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA LOCAL INFILE 'C:/Users/SUJIT/OneDrive/Desktop/IDBMS Assignment/IAI-DBMS/TAE-1/archive/customer_reviews_clean.csv'
INTO TABLE customer_reviews_complete
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA LOCAL INFILE 'C:/Users/SUJIT/OneDrive/Desktop/IDBMS Assignment/IAI-DBMS/TAE-1/archive/support_tickets.csv'
INTO TABLE support_tickets
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;