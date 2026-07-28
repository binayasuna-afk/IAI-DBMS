-- Q3(a)

SELECT
    issue_category,
    ROUND(AVG(resolution_time_hours), 2) AS resolution_time_hours,
    ROUND(AVG(customer_satisfaction_score), 2) AS customer_satisfaction_score
FROM support_tickets
WHERE priority = 'High'
  AND resolution_status = 'Closed'
GROUP BY issue_category
HAVING COUNT(ticket_id) > 5;

-- Q3(b)

WITH interaction_cte AS (
    SELECT
        c.preferred_channel,
        COUNT(*) AS add_to_cart_count
    FROM customers c
    JOIN interactions i
        ON c.customer_id = i.customer_id
    WHERE i.interaction_type = 'Add to Cart'
    GROUP BY c.preferred_channel
),

revenue_cte AS (
    SELECT
        c.preferred_channel,
        SUM(t.quantity * t.unit_price) AS total_revenue
    FROM customers c
    JOIN transactions t
        ON c.customer_id = t.customer_id
    GROUP BY c.preferred_channel
),

ticket_cte AS (
    SELECT
        c.preferred_channel,
        COUNT(*) AS total_support_tickets
    FROM customers c
    JOIN support_tickets s
        ON c.customer_id = s.customer_id
    GROUP BY c.preferred_channel
)

SELECT
    c.preferred_channel,
    COUNT(DISTINCT c.customer_id) AS total_registered_customers,
    COALESCE(i.add_to_cart_count, 0) AS total_add_to_cart_interactions,
    COALESCE(r.total_revenue, 0) AS total_revenue_generated,
    COALESCE(t.total_support_tickets, 0) AS total_support_tickets_raised
FROM customers c
LEFT JOIN interaction_cte i
    ON c.preferred_channel = i.preferred_channel
LEFT JOIN revenue_cte r
    ON c.preferred_channel = r.preferred_channel
LEFT JOIN ticket_cte t
    ON c.preferred_channel = t.preferred_channel
GROUP BY
    c.preferred_channel,
    i.add_to_cart_count,
    r.total_revenue,
    t.total_support_tickets
ORDER BY total_revenue_generated DESC;