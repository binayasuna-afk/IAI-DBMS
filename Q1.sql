USE retail_analytics;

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
    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id)
);