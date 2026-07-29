CREATE TABLE IF NOT EXISTS customers(
    customer_id INT PRIMARY KET,
    full_name VARCHAR(100),
    email VARCHAR(100)
    city VARCHAR(50),
    state VARCHAR(50),
    preferred_channel VARCHAR(50),
    registration_date DATE
);

CREATE TABLE IF NOT EXISTS transactions(
    transaction_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    total_amount DECIMAL(10,2),
    store_location VARCHAR(50),
    payment_method VARCHAR(50),
    transaction_date DATETIME,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE IF NOT EXISTS interactions(
    interaction_id INT PRIMARY KEY,
    customer_id INT,
    interaction_type VARCHAR(50),
    session_duration INT,
    channel VARCHAR(50),
    interaction_date DATETIME,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE IF NOT EXISTS campaigns(
    campaign_id INT PRIMARY KEY,
    campaign_name VARCHAR(100),
    budget DECIMAL(10,2),
    impressions INT,
    clicks INT,
    conversations INT,
);

CREATE TABLE IF EXISTS customer_reviews_complete(
    review_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    star_rating INT,
    review_text TEXT,
    review_date DATETIME,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE IF NOT EXISTS support_tickets(
    ticket_id INT PRIMARY KEY,
    customer_id INT,
    issue_category VARCHAR(100),
    priority VARCHAR(20),
    status VARCHAR(20),
    resolution_time_hours DECIMAL(10,2),
    customer-satisfaction_score DECIMAL(3,2),
    created_at DATETIME,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
); 