 -- Q3(a)
SELECT
    issue_category,
    ROUND(AVG(resolution_time_hours), 2) AS resolution_time_hours,
    ROUND(AVG(customer_satisfaction_score), 2) AS customer_satisfaction_score
FROM support_tickets
WHERE priority = 'High'
AND resolution_status = 'Closed'
GROUP BY issue_category
HAVING COUNT(*) > 5;


-- Q3(b)
WITH interaction_counts AS (
    SELECT customer_id,
           COUNT(*) AS add_to_cart_count
    FROM interactions
    WHERE interaction_type = 'Add to Cart'
    GROUP BY customer_id
),
revenue_counts AS (
    SELECT customer_id,
           SUM(quantity * price) AS revenue
    FROM transactions
    GROUP BY customer_id
),
ticket_counts AS (
    SELECT customer_id,
           COUNT(*) AS ticket_count
    FROM support_tickets
    GROUP BY customer_id
)

SELECT
    c.preferred_channel,
    COUNT(DISTINCT c.customer_id) AS total_registered_customers,
    COALESCE(SUM(ic.add_to_cart_count),0) AS total_add_to_cart_interactions,
    COALESCE(SUM(rc.revenue),0) AS total_revenue_generated,
    COALESCE(SUM(tc.ticket_count),0) AS total_support_tickets
FROM customers c
LEFT JOIN interaction_counts ic
ON c.customer_id = ic.customer_id
LEFT JOIN revenue_counts rc
ON c.customer_id = rc.customer_id
LEFT JOIN ticket_counts tc
ON c.customer_id = tc.customer_id
GROUP BY c.preferred_channel
ORDER BY total_revenue_generated DESC;