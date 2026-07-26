-- Q3
-- Roll No: 71

-- Q3(a): Support Metrics & Category Filtering

SELECT
    issue_category,
    ROUND(AVG(resolution_time_hours), 2) AS avg_resolution_time_hours,
    ROUND(AVG(customer_satisfaction_score), 2) AS avg_customer_satisfaction_score
FROM support_tickets
WHERE priority = 'High'
  AND resolution_status = 'Closed'
GROUP BY issue_category
HAVING COUNT(*) > 5;




-- Q3(b): Multi-Table CTE / Cross-Channel Behavioral Analysis

WITH customer_counts AS (
    SELECT
        preferred_channel,
        COUNT(*) AS total_registered_customers
    FROM customers
    GROUP BY preferred_channel
),

interaction_counts AS (
    SELECT
        c.preferred_channel,
        COUNT(i.interaction_id) AS total_add_to_cart_interactions
    FROM customers c
    JOIN interactions i
        ON c.customer_id = i.customer_id
    WHERE i.interaction_type = 'Add to Cart'
    GROUP BY c.preferred_channel
),

revenue_totals AS (
    SELECT
        c.preferred_channel,
        SUM(t.quantity * t.price) AS total_revenue
    FROM customers c
    JOIN transactions t
        ON c.customer_id = t.customer_id
    GROUP BY c.preferred_channel
),

ticket_counts AS (
    SELECT
        c.preferred_channel,
        COUNT(s.ticket_id) AS total_support_tickets
    FROM customers c
    JOIN support_tickets s
        ON c.customer_id = s.customer_id
    GROUP BY c.preferred_channel
)

SELECT
    cc.preferred_channel,
    cc.total_registered_customers,
    COALESCE(ic.total_add_to_cart_interactions, 0)
        AS total_add_to_cart_interactions,
    ROUND(COALESCE(rt.total_revenue, 0), 2)
        AS total_revenue,
    COALESCE(tc.total_support_tickets, 0)
        AS total_support_tickets
FROM customer_counts cc
LEFT JOIN interaction_counts ic
    ON cc.preferred_channel = ic.preferred_channel
LEFT JOIN revenue_totals rt
    ON cc.preferred_channel = rt.preferred_channel
LEFT JOIN ticket_counts tc
    ON cc.preferred_channel = tc.preferred_channel
ORDER BY total_revenue DESC;