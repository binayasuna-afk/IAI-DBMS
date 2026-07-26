-- a) Basic Filtering & Ordering
select full_name, email, city, preferred_channel 
from `customers` 
where (state = 'California' OR state = 'Texas') 
  and registration_date > '2023-01-01' 
order by full_name asc;

-- b) Multi-Table Aggregation with Conditional Filtering
SELECT 
    c.customer_id, 
    c.full_name, 
    c.email, 
    ROUND(SUM(t.quantity * t.price), 2) AS total_spent, 
    COUNT(t.transaction_id) as total_transactions
FROM customers c
JOIN `transactions` t ON c.customer_id = t.customer_id
WHERE t.store_location = 'Online'
GROUP BY c.customer_id, c.full_name, c.email
HAVING SUM(t.quantity * t.price) > 1000 
   AND COUNT(t.transaction_id) >= 3
ORDER BY total_spent DESC;