create database if not exists aidbms_tae1;
create database if not exists aidbms_tae1;

use aidbms_tae1;

create table customers (
    customer_id varchar(50) primary key,
    full_name varchar(100),
    age int,
    gender varchar(20),
    email varchar(150),
    phone varchar(30),
    street_address varchar(255),
    city varchar(100),
    state varchar(100),
    zip_code varchar(20),
    registration_date date,
    preferred_channel varchar(30)
);

create table transactions (
    transaction_id varchar(50) primary key,
    customer_id varchar(50),
    product_name varchar(150),
    product_category varchar(80),
    quantity int,
    price decimal(10,2),
    transaction_date date,
    store_location varchar(100),
    payment_method varchar(50),
    discount_applied decimal(5,2),
    foreign key (customer_id) references customers(customer_id)
);

create table interactions (
    interaction_id varchar(50) primary key,
    customer_id varchar(50),
    channel varchar(50),
    interaction_type varchar(50),
    interaction_date datetime,
    duration decimal(8,2),
    page_or_product varchar(150),
    session_id varchar(100),
    foreign key (customer_id) references customers(customer_id)
);

create table campaigns (
    campaign_id varchar(50) primary key,
    campaign_name varchar(150),
    campaign_type varchar(50),
    start_date date,
    end_date date,
    target_segment varchar(100),
    budget decimal(12,2),
    impressions int,
    clicks int,
    conversions int,
    conversion_rate decimal(5,4),
    roi decimal(8,2)
);

create table customer_reviews_complete (
    review_id varchar(50) primary key,
    customer_id varchar(50),
    product_name varchar(150),
    product_category varchar(80),
    full_name varchar(100),
    transaction_date date,
    review_date date,
    rating int,
    review_title varchar(255),
    review_text text,
    foreign key (customer_id) references customers(customer_id)
);

create table support_tickets (
    ticket_id varchar(50) primary key,
    customer_id varchar(50),
    issue_category varchar(80),
    priority varchar(20),
    submission_date datetime,
    resolution_date datetime,
    resolution_status varchar(30),
    resolution_time_hours decimal(8,2),
    customer_satisfaction_score decimal(3,2),
    notes text,
    foreign key (customer_id) references customers(customer_id)
);

select * from customers;
select * from transactions;
select * from interactions;
select * from campaigns;
select * from customer_reviews_complete;
select * from support_tickets;
