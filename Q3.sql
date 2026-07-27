USE retail_analytics;

-- Q3 a) INTERMEDIATE: Support Metrics & Category Filtering

SELECT
    issue_category,
    ROUND(AVG(resolution_time_hours), 2) AS avg_resolution_time_hours,
    ROUND(AVG(customer_satisfaction_score), 2) AS avg_customer_satisfaction_score,
    COUNT(*) AS ticket_count
FROM support_tickets
WHERE priority = 'High'
  AND resolution_status = 'Resolved'
GROUP BY issue_category
HAVING COUNT(*) > 5
ORDER BY avg_resolution_time_hours DESC;

-- Q3 b) VERY HARD: Multi-Table CTE / Cross-Channel Behavioral Analysis

WITH customer_counts AS (
    SELECT
        preferred_channel,
        COUNT(*) AS total_registered_customers
    FROM customers
    GROUP BY preferred_channel
),

cart_counts AS (
    SELECT
        c.preferred_channel,
        COUNT(*) AS total_add_to_cart
    FROM interactions i
    JOIN customers c
        ON i.customer_id = c.customer_id
    WHERE i.interaction_type = 'add_to_cart'
    GROUP BY c.preferred_channel
),

revenue_by_channel AS (
    SELECT
        c.preferred_channel,
        SUM(t.quantity * t.price) AS total_revenue
    FROM transactions t
    JOIN customers c
        ON t.customer_id = c.customer_id
    GROUP BY c.preferred_channel
),

ticket_counts AS (
    SELECT
        c.preferred_channel,
        COUNT(*) AS total_support_tickets
    FROM support_tickets s
    JOIN customers c
        ON s.customer_id = c.customer_id
    GROUP BY c.preferred_channel
)

SELECT
    cc.preferred_channel,
    cc.total_registered_customers,
    COALESCE(ca.total_add_to_cart, 0) AS total_add_to_cart,
    COALESCE(ROUND(rv.total_revenue, 2), 0.00) AS total_revenue,
    COALESCE(tk.total_support_tickets, 0) AS total_support_tickets
FROM customer_counts cc
LEFT JOIN cart_counts ca
    ON cc.preferred_channel = ca.preferred_channel
LEFT JOIN revenue_by_channel rv
    ON cc.preferred_channel = rv.preferred_channel
LEFT JOIN ticket_counts tk
    ON cc.preferred_channel = tk.preferred_channel
ORDER BY total_revenue DESC;