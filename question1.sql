create database iai_dbms;
use iai_dbms

create table customers(customer_id  varchar(36) primary key,full_name  VARCHAR(100), age INT ,gender VARCHAR(20) ,email VARCHAR(150), phone VARCHAR(30), street_address VARCHAR(255), city VARCHAR(100), state VARCHAR(100), zip_code  varchar(50), registration_date DATE, preferred_channel VARCHAR(30));
create table transactions( transaction_id varchar(36) primary key ,    customer_id varchar(36), product_name VARCHAR(150), product_category VARCHAR(80), quantity INT, price DECIMAL(10,2), transaction_date DATE, store_location VARCHAR(100) , payment_method VARCHAR(50) , discount_applied int,foreign key(customer_id) references customers(customer_id));

 
 create table interactions(interaction_id varchar(36) primary key , customer_id  varchar(36),
 channel VARCHAR(50) , interaction_type VARCHAR(50) , interaction_date  DATEtime , duration  int, page_or_product VARCHAR(150) , session_id VARCHAR(100), foreign key(customer_id) references customers(customer_id));
 
 create table campaigns( campaign_id  varchar(36) primary key , campaign_name VARCHAR(150) , campaign_type VARCHAR(50), start_date DATE , end_date DATE , target_segment VARCHAR(100) , budget DECIMAL(12,2), impressions INT , clicks INT , conversions  INT , conversion_rate DECIMAL(5,4) , roi DECIMAL(8,2));
 
 create table customer_reviews_complete( review_id  varchar(36) , customer_id  varchar(36), product_name VARCHAR(150),
 product_category VARCHAR(80) , full_name VARCHAR(100) , transaction_date DATE , review_date DATE , rating INT , review_title VARCHAR(255) , review_text TEXT,foreign key(customer_id) references customers(customer_id));
 
 create table support_tickets ( ticket_id  varchar(36) , customer_id  varchar(36) , issue_category VARCHAR(80) , priority VARCHAR(20) , submission_date DATEtime , resolution_date DATEtime , resolution_status VARCHAR(30) , resolution_time_hours  int , 	customer_satisfaction_score int , notes  TEXT,foreign key(customer_id) references customers(customer_id));
 select * from transactions
select* from customers;
select * from campaigns;
select * from interactions;
select* from support_tickets;
select * from customer_reviews_complete;








