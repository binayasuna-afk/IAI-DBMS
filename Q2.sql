-- =====================================================
-- a) Basic Filtering and Ordering
-- =====================================================

SELECT
    full_name,
    email,
    city,
    preferred_channel
FROM customers
WHERE
    (state = 'California' OR state = 'Texas')
    AND registration_date > '2023-01-01'
ORDER BY full_name ASC;


-- =====================================================
-- b) Multi-Table Aggregation with Conditional Filtering
-- =====================================================

SELECT
    c.customer_id,
    c.full_name,
    c.email,
    ROUND(SUM(t.quantity * t.price), 2) AS total_spent,
    COUNT(t.transaction_id) AS total_transactions
FROM customers c
JOIN transactions t
    ON c.customer_id = t.customer_id
WHERE
    t.store_location = 'Online'
GROUP BY
    c.customer_id,
    c.full_name,
    c.email
HAVING
    SUM(t.quantity * t.price) > 1000
    AND COUNT(t.transaction_id) >= 3
ORDER BY total_spent DESC;