USE AIA_dbms;

SELECT
    full_name,
    email,
    city,
    preferred_channel
FROM customers
WHERE state IN ('Texas', 'California')
  AND registration_date >= '2023-01-01'
ORDER BY full_name ASC;

-- Query 2
SELECT
    c.customer_id,
    c.full_name,
    c.email,
    SUM(t.quantity * t.price) AS total_spent,
    COUNT(t.transaction_id) AS total_transactions
FROM customers AS c
JOIN transactions AS t
    ON c.customer_id = t.customer_id
WHERE t.store_location = 'Online'
GROUP BY
    c.customer_id,
    c.full_name,
    c.email
HAVING
    SUM(t.quantity * t.price) > 1000
    AND COUNT(t.transaction_id) >= 3
ORDER BY total_spent DESC;