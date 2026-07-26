USE customer_analytics;

-- Q2 (a) High-Value Online Customers
SELECT 
    c.customer_id,
    c.full_name,
    c.email,
    ROUND(SUM(t.quantity * t.price), 2) AS total_spent,
    COUNT(t.transaction_id) AS total_transactions
FROM customers c
JOIN transactions t ON c.customer_id = t.customer_id
WHERE t.store_location = 'Online'
GROUP BY c.customer_id, c.full_name, c.email
HAVING SUM(t.quantity * t.price) > 1000 
   AND COUNT(t.transaction_id) >= 3
ORDER BY total_spent DESC;

-- Q2 (b) Support Metrics & Category Filtering
SELECT 
    issue_category,
    ROUND(AVG(resolution_time_hours), 2) AS avg_resolution_time,
    ROUND(AVG(customer_satisfaction_score), 2) AS avg_csat_score
FROM support_tickets
WHERE priority = 'High' 
  AND (resolution_status = 'Closed' OR resolution_status = 'Resolved')
GROUP BY issue_category
HAVING COUNT(*) > 5;