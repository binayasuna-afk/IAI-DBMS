SELECT
    issue_category,
    ROUND(AVG(resolution_time_hours), 2) AS average_resolution_time,
    ROUND(AVG(customer_satisfaction_score), 2) AS average_customer_satisfaction
FROM support_tickets
WHERE priority = 'High'
  AND resolution_status = 'Closed'
GROUP BY issue_category
HAVING COUNT(ticket_id) > 5;


WITH interaction_cte AS (
    SELECT
        customer_id,
        COUNT(*) AS total_add_to_cart
    FROM interactions
    WHERE interaction_type = 'Add to Cart'
    GROUP BY customer_id
),

transaction_cte AS (
    SELECT
        customer_id,
        SUM(quantity * price) AS total_revenue
    FROM transactions
    GROUP BY customer_id
),

ticket_cte AS (
    SELECT
        customer_id,
        COUNT(*) AS total_support_tickets
    FROM support_tickets
    GROUP BY customer_id
)

SELECT
    c.preferred_channel,
    COUNT(DISTINCT c.customer_id) AS total_registered_customers,
    COALESCE(SUM(i.total_add_to_cart), 0) AS total_add_to_cart_interactions,
    ROUND(COALESCE(SUM(t.total_revenue), 2), 2) AS total_revenue,
    COALESCE(SUM(s.total_support_tickets), 0) AS total_support_tickets
FROM customers c
LEFT JOIN interaction_cte i
    ON c.customer_id = i.customer_id
LEFT JOIN transaction_cte t
    ON c.customer_id = t.customer_id
LEFT JOIN ticket_cte s
    ON c.customer_id = s.customer_id
GROUP BY c.preferred_channel
ORDER BY total_revenue DESC;