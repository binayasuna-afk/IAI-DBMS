SELECT
issue_category,
ROUND(AVG(resolution_time_hours),2) AS resolution_time_hours,
ROUND(AVG(customer_satisfaction_score),2) AS customer_satisfaction_score
FROM support_tickets
WHERE priority='High'
AND resolution_status='Closed'
GROUP BY issue_category
HAVING COUNT(ticket_id)>5;

WITH channel_data AS (
SELECT
c.preferred_channel,
COUNT(DISTINCT c.customer_id) AS total_registered_customers,
SUM(CASE WHEN i.interaction_type='Add to Cart' THEN 1 ELSE 0 END) AS total_add_to_cart,
COALESCE(SUM(t.quantity*t.price),0) AS total_revenue_generated,
COUNT(DISTINCT s.ticket_id) AS total_support_tickets
FROM customers c
LEFT JOIN interactions i ON c.customer_id=i.customer_id
LEFT JOIN transactions t ON c.customer_id=t.customer_id
LEFT JOIN support_tickets s ON c.customer_id=s.customer_id
GROUP BY c.preferred_channel
)
SELECT *
FROM channel_data
ORDER BY total_revenue_generated DESC;
