USE retail_customer_analytics;

-- Q3(a): Support metrics for completed high-priority tickets
-- The assignment says 'Closed', but the supplied dataset uses 'Resolved'.
SELECT
    issue_category,
    ROUND(AVG(resolution_time_hours), 2)
        AS average_resolution_time_hours,
    ROUND(AVG(customer_satisfaction_score), 2)
        AS average_customer_satisfaction_score
FROM support_tickets
WHERE priority = 'High'
  AND resolution_status = 'Resolved'
GROUP BY issue_category
HAVING COUNT(*) > 5
ORDER BY issue_category ASC;


-- Q3(b): Cross-channel behavioural analysis
WITH customer_counts AS (
    SELECT
        COALESCE(preferred_channel, 'Not Specified')
            AS preferred_channel,
        COUNT(*) AS total_registered_customers
    FROM customers
    GROUP BY COALESCE(preferred_channel, 'Not Specified')
),

interaction_counts AS (
    SELECT
        COALESCE(c.preferred_channel, 'Not Specified')
            AS preferred_channel,
        COUNT(i.interaction_id) AS total_add_to_cart_interactions
    FROM customers AS c
    LEFT JOIN interactions AS i
        ON c.customer_id = i.customer_id
       AND i.interaction_type = 'add_to_cart'
    GROUP BY COALESCE(c.preferred_channel, 'Not Specified')
),

revenue_totals AS (
    SELECT
        COALESCE(c.preferred_channel, 'Not Specified')
            AS preferred_channel,
        ROUND(
            COALESCE(SUM(t.quantity * t.price), 0),
            2
        ) AS total_revenue
    FROM customers AS c
    LEFT JOIN transactions AS t
        ON c.customer_id = t.customer_id
    GROUP BY COALESCE(c.preferred_channel, 'Not Specified')
),

ticket_counts AS (
    SELECT
        COALESCE(c.preferred_channel, 'Not Specified')
            AS preferred_channel,
        COUNT(st.ticket_id) AS total_support_tickets
    FROM customers AS c
    LEFT JOIN support_tickets AS st
        ON c.customer_id = st.customer_id
    GROUP BY COALESCE(c.preferred_channel, 'Not Specified')
)

SELECT
    cc.preferred_channel,
    cc.total_registered_customers,
    COALESCE(ic.total_add_to_cart_interactions, 0)
        AS total_add_to_cart_interactions,
    COALESCE(rt.total_revenue, 0) AS total_revenue,
    COALESCE(tc.total_support_tickets, 0)
        AS total_support_tickets
FROM customer_counts AS cc
LEFT JOIN interaction_counts AS ic
    ON cc.preferred_channel = ic.preferred_channel
LEFT JOIN revenue_totals AS rt
    ON cc.preferred_channel = rt.preferred_channel
LEFT JOIN ticket_counts AS tc
    ON cc.preferred_channel = tc.preferred_channel
ORDER BY total_revenue DESC;