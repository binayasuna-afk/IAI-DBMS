SELECT
    full_name,
    email,
    city,
    preferred_channel
FROM customers
WHERE
    registration_date > '2023-01-01'
    AND state IN ('California', 'Texas')
ORDER BY
    full_name;


SELECT
    c.customer_id,
    c.full_name,
    c.email,
    COUNT(t.transaction_id) AS total_transactions,
    ROUND(SUM(price * quantity), 2) AS total_spent
FROM customers AS c
INNER JOIN transactions AS t
        ON c.customer_id = t.customer_id
WHERE
    t.store_location = 'Online'
GROUP BY
    c.customer_id,
    c.full_name,
    c.email
HAVING
    COUNT(t.transaction_id) >= 3
    AND SUM(price * quantity) > 1000
ORDER BY
    total_spent DESC;