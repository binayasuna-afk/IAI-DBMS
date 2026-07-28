-- =====================================================
-- a) Support Metrics and Category Filtering
-- =====================================================

SELECT
    issue_category,
    ROUND(AVG(resolution_time_hours), 2) AS avg_resolution_time,
    ROUND(AVG(customer_satisfaction_score), 2) AS avg_satisfaction_score
FROM support_tickets
WHERE
    priority = 'High'
    AND resolution_status = 'Closed'
GROUP BY
    issue_category
HAVING
    COUNT(ticket_id) > 5;


-- =====================================================
-- b) Multi-Table Subquery for Cross-Channel Behavioral Analysis
-- =====================================================

SELECT
    cc.preferred_channel,
    cc.total_customers,
    COALESCE(ci.total_add_to_cart, 0) AS total_add_to_cart,
    COALESCE(cr.total_revenue, 0) AS total_revenue,
    COALESCE(cs.total_tickets, 0) AS total_tickets
FROM
(
    SELECT
        preferred_channel,
        COUNT(customer_id) AS total_customers
    FROM customers
    GROUP BY preferred_channel
) cc

LEFT JOIN
(
    SELECT
        c.preferred_channel,
        COUNT(i.interaction_id) AS total_add_to_cart
    FROM customers c
    LEFT JOIN interactions i
        ON c.customer_id = i.customer_id
        AND i.interaction_type = 'Add to Cart'
    GROUP BY c.preferred_channel
) ci
ON cc.preferred_channel = ci.preferred_channel

LEFT JOIN
(
    SELECT
        c.preferred_channel,
        SUM(t.quantity * t.price) AS total_revenue
    FROM customers c
    LEFT JOIN transactions t
        ON c.customer_id = t.customer_id
    GROUP BY c.preferred_channel
) cr
ON cc.preferred_channel = cr.preferred_channel

LEFT JOIN
(
    SELECT
        c.preferred_channel,
        COUNT(s.ticket_id) AS total_tickets
    FROM customers c
    LEFT JOIN support_tickets s
        ON c.customer_id = s.customer_id
    GROUP BY c.preferred_channel
) cs
ON cc.preferred_channel = cs.preferred_channel

ORDER BY total_revenue DESC;