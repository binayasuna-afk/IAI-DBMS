USE retail_analytics;

SELECT 
    issue_category,
    ROUND(AVG(resolution_time_hours), 2) AS resolution_time_hours,
    ROUND(AVG(customer_satisfaction_score), 2) AS customer_satisfaction_score
FROM 
    support_tickets
WHERE 
    priority = 'High'
    AND status = 'Closed'
GROUP BY 
    issue_category
HAVING 
    COUNT(ticket_id) > 5;

WITH CustCount AS (
    SELECT preferred_channel, COUNT(customer_id) AS total_customers
    FROM customers
    GROUP BY preferred_channel
),
CartInteractions AS (
    SELECT c.preferred_channel, COUNT(i.interaction_id) AS add_to_cart_count
    FROM customers c
    LEFT JOIN interactions i ON c.customer_id = i.customer_id AND i.interaction_type = 'Add to Cart'
    GROUP BY c.preferred_channel
),
RevenueData AS (
    SELECT c.preferred_channel, COALESCE(SUM(t.total_amount), 0) AS total_revenue
    FROM customers c
    LEFT JOIN transactions t ON c.customer_id = t.customer_id
    GROUP BY c.preferred_channel
),
TicketsData AS (
    SELECT c.preferred_channel, COUNT(st.ticket_id) AS total_tickets
    FROM customers c
    LEFT JOIN support_tickets st ON c.customer_id = st.customer_id
    GROUP BY c.preferred_channel
)
SELECT 
    cc.preferred_channel,
    cc.total_customers,
    COALESCE(ci.add_to_cart_count, 0) AS add_to_cart_count,
    COALESCE(rd.total_revenue, 0.00) AS total_revenue,
    COALESCE(td.total_tickets, 0) AS total_tickets
FROM 
    CustCount cc
LEFT JOIN CartInteractions ci ON cc.preferred_channel = ci.preferred_channel
LEFT JOIN RevenueData rd ON cc.preferred_channel = rd.preferred_channel
LEFT JOIN TicketsData td ON cc.preferred_channel = td.preferred_channel
ORDER BY 
    total_revenue DESC;