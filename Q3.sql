
SELECT 
    issue_category,
    ROUND(AVG(resolution_time_hours), 2) AS avg_resolution_time,
    ROUND(AVG(customer_satisfaction_score), 2) AS avg_satisfaction_score
FROM 
    support_tickets
WHERE 
    priority = 'High' 
    AND resolution_status = 'Resolved'
GROUP BY 
    issue_category
HAVING 
    COUNT(ticket_id) > 5;


WITH ChannelCustomers AS (
    SELECT preferred_channel, COUNT(DISTINCT customer_id) AS total_registered
    FROM customers
    GROUP BY preferred_channel
),
ChannelInteractions AS (
    SELECT c.preferred_channel, COUNT(i.interaction_id) AS total_add_to_cart
    FROM customers c
    LEFT JOIN interactions i ON c.customer_id = i.customer_id 
        AND i.interaction_type = 'Add to Cart'
    GROUP BY c.preferred_channel
),
ChannelRevenue AS (
    SELECT c.preferred_channel, SUM(t.price) AS total_revenue
    FROM customers c
    LEFT JOIN transactions t ON c.customer_id = t.customer_id
    GROUP BY c.preferred_channel
),
ChannelSupport AS (
    SELECT c.preferred_channel, COUNT(s.ticket_id) AS total_support_tickets
    FROM customers c
    LEFT JOIN support_tickets s ON c.customer_id = s.customer_id
    GROUP BY c.preferred_channel
)


SELECT 
    cc.preferred_channel,
    cc.total_registered AS 'Total registered customers',
    COALESCE(ci.total_add_to_cart, 0) AS 'Total count of Add to Cart',
    COALESCE(cr.total_revenue, 0) AS 'Total revenue generated',
    COALESCE(cs.total_support_tickets, 0) AS 'Total count of support tickets raised'
FROM 
    ChannelCustomers cc
LEFT JOIN ChannelInteractions ci ON cc.preferred_channel = ci.preferred_channel
LEFT JOIN ChannelRevenue cr ON cc.preferred_channel = cr.preferred_channel
LEFT JOIN ChannelSupport cs ON cc.preferred_channel = cs.preferred_channel
ORDER BY 
    cr.total_revenue DESC;