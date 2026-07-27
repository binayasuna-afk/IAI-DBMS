USE AIA_dbms;

SELECT
    issue_category,
    priority,
    resolution_status,
    COUNT(*) AS ticket,
    AVG(resolution_time_hours) AS avg_resolution_time,
    AVG(customer_satisfaction_score) AS avg_satisfaction_score
FROM support_tickets
WHERE priority = 'High'
  AND resolution_status = 'Closed'
GROUP BY
    issue_category,
    priority,
    resolution_status
HAVING COUNT(*) > 5;



SELECT
    c.preferred_channel,
    ROUND(SUM(t.price * t.quantity), 2) AS total_revenue,
    COUNT(DISTINCT c.customer_id) AS total_registered_customer,
    COUNT(DISTINCT CASE
        WHEN i.interaction_type = 'Add to Cart'
        THEN i.interaction_id
    END) AS add_to_cart_count,
    COUNT(DISTINCT s.ticket_id) AS total_support_tickets
FROM customers AS c
LEFT JOIN transactions AS t
    ON c.customer_id = t.customer_id
LEFT JOIN interactions AS i
    ON c.customer_id = i.customer_id
LEFT JOIN support_tickets AS s
    ON c.customer_id = s.customer_id
GROUP BY c.preferred_channel
ORDER BY total_revenue DESC;