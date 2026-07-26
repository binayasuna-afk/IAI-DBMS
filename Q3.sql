USE customer_analytics;

-- Q3 Multi-Table CTE / Cross-Channel Behavioral Analysis
WITH customer_counts AS (
    SELECT 
        preferred_channel,
        COUNT(customer_id) AS total_registered_customers
    FROM customers
    WHERE preferred_channel IS NOT NULL
    GROUP BY preferred_channel
),
cart_interactions AS (
    SELECT 
        c.preferred_channel,
        COUNT(i.interaction_id) AS total_add_to_cart
    FROM customers c
    JOIN interactions i ON c.customer_id = i.customer_id
    WHERE LOWER(i.interaction_type) = 'add_to_cart'
      AND c.preferred_channel IS NOT NULL
    GROUP BY c.preferred_channel
),
revenue_summary AS (
    SELECT 
        c.preferred_channel,
        SUM(t.quantity * t.price) AS total_revenue
    FROM customers c
    JOIN transactions t ON c.customer_id = t.customer_id
    WHERE c.preferred_channel IS NOT NULL
    GROUP BY c.preferred_channel
),
support_summary AS (
    SELECT 
        c.preferred_channel,
        COUNT(s.ticket_id) AS total_support_tickets
    FROM customers c
    JOIN support_tickets s ON c.customer_id = s.customer_id
    WHERE c.preferred_channel IS NOT NULL
    GROUP BY c.preferred_channel
)
SELECT 
    cc.preferred_channel,
    cc.total_registered_customers,
    COALESCE(ci.total_add_to_cart, 0) AS total_add_to_cart_interactions,
    COALESCE(ROUND(rs.total_revenue, 2), 0.00) AS total_revenue,
    COALESCE(ss.total_support_tickets, 0) AS total_support_tickets
FROM customer_counts cc
LEFT JOIN cart_interactions ci ON cc.preferred_channel = ci.preferred_channel
LEFT JOIN revenue_summary rs ON cc.preferred_channel = rs.preferred_channel
LEFT JOIN support_summary ss ON cc.preferred_channel = ss.preferred_channel
ORDER BY total_revenue DESC;