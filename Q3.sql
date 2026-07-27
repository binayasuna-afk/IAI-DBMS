s-- ==========================================
-- Q3(a)
-- Support Metrics & Category Filtering
-- ==========================================

SELECT
    issue_category,
    ROUND(AVG(resolution_time_hours),2) AS avg_resolution_time_hours,
    ROUND(AVG(customer_satisfaction_score),2) AS avg_customer_satisfaction_score,
    COUNT(*) AS high_priority_tickets
FROM support_tickets
WHERE priority='High'
  AND resolution_status='Closed without Resolution'
GROUP BY issue_category
HAVING COUNT(*) > 5;

-- ==========================================
-- Q3(b)
-- Cross-Channel Behavioral Analysis
-- ==========================================

WITH customer_count AS (
    SELECT
        preferred_channel,
        COUNT(*) AS total_registered_customers
    FROM customers
    GROUP BY preferred_channel
),

cart_count AS (
    SELECT
        c.preferred_channel,
        COUNT(*) AS total_add_to_cart
    FROM customers c
    LEFT JOIN interactions i
        ON c.customer_id=i.customer_id
    WHERE i.interaction_type='add_to_cart'
    GROUP BY c.preferred_channel
),

revenue_count AS (
    SELECT
        c.preferred_channel,
        ROUND(SUM(t.price*t.quantity),2) AS total_revenue
    FROM customers c
    LEFT JOIN transactions t
        ON c.customer_id=t.customer_id
    GROUP BY c.preferred_channel
),

ticket_count AS (
    SELECT
        c.preferred_channel,
        COUNT(s.ticket_id) AS total_support_tickets
    FROM customers c
    LEFT JOIN support_tickets s
        ON c.customer_id=s.customer_id
    GROUP BY c.preferred_channel
)

SELECT
    cc.preferred_channel,
    cc.total_registered_customers,
    COALESCE(ac.total_add_to_cart,0) AS total_add_to_cart,
    COALESCE(rc.total_revenue,0) AS total_revenue,
    COALESCE(tc.total_support_tickets,0) AS total_support_tickets
FROM customer_count cc
LEFT JOIN cart_count ac
    ON cc.preferred_channel=ac.preferred_channel
LEFT JOIN revenue_count rc
    ON cc.preferred_channel=rc.preferred_channel
LEFT JOIN ticket_count tc
    ON cc.preferred_channel=tc.preferred_channel
ORDER BY total_revenue DESC;
