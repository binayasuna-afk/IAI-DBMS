USE retail_customer_analytics;

-- Q2(a): Customers from California or Texas registered after 1 January 2023
SELECT
    full_name,
    email,
    city,
    preferred_channel
FROM customers
WHERE state IN ('California', 'Texas')
  AND registration_date > '2023-01-01'
ORDER BY full_name ASC;


-- Q2(b): High-value customers with more than $1,000 spent
-- across at least 3 separate Online transactions
SELECT
    c.customer_id,
    c.full_name,
    c.email,
    ROUND(SUM(t.quantity * t.price), 2) AS total_spent,
    COUNT(DISTINCT t.transaction_id) AS total_transactions
FROM customers AS c
INNER JOIN transactions AS t
    ON c.customer_id = t.customer_id
WHERE t.store_location = 'Online'
GROUP BY
    c.customer_id,
    c.full_name,
    c.email
HAVING SUM(t.quantity * t.price) > 1000
   AND COUNT(DISTINCT t.transaction_id) >= 3
ORDER BY total_spent DESC;