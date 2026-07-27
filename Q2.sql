SELECT 
    c.customer_id,
    c.full_name,
    c.email,
    COUNT(t.transaction_id) AS total_transactions,
    SUM(t.amount) AS total_spent
FROM customers c
JOIN transactions t 
    ON c.customer_id = t.customer_id
WHERE t.payment_method = 'Online' -- or channel/payment filter as required
GROUP BY c.customer_id, c.full_name, c.email
HAVING COUNT(t.transaction_id) >= 3 
   AND SUM(t.amount) > 1000
ORDER BY total_spent DESC;