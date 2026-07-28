USE tae1;

-- Q3(a): Support Metrics & Category Filtering

SELECT
    issue_category,
    ROUND(AVG(resolution_time_hours), 2) AS avg_resolution_time,
    ROUND(AVG(customer_satisfaction_score), 2) AS avg_customer_satisfaction
FROM support_tickets
WHERE priority = 'High'
  AND resolution_status = 'Closed'
GROUP BY issue_category
HAVING COUNT(ticket_id) > 5;


-- Q3(b): Multi-Table CTE / Cross-Channel Behavioral Analysis

WITH customer_summary AS (
    SELECT
        preferred_channel,
        COUNT(DISTINCT customer_id) AS total_registered_customers
    FROM customers
    GROUP BY preferred_channel
),
interaction_summary AS (
    SELECT
        c.preferred_channel,
        COUNT(i.interaction_id) AS total_add_to_cart
    FROM customers c
    LEFT JOIN interactions i
        ON c.customer_id = i.customer_id
    WHERE i.interaction_type = 'Add to Cart'
    GROUP BY c.preferred_channel
),
transaction_summary AS (
    SELECT
        c.preferred_channel,
        ROUND(SUM(t.quantity * t.price), 2) AS total_revenue
    FROM customers c
    LEFT JOIN transactions t
        ON c.customer_id = t.customer_id
    GROUP BY c.preferred_channel
),
ticket_summary AS (
    SELECT
        c.preferred_channel,
        COUNT(s.ticket_id) AS total_support_tickets
    FROM customers c
    LEFT JOIN support_tickets s
        ON c.customer_id = s.customer_id
    GROUP BY c.preferred_channel
)

SELECT
    cs.preferred_channel,
    cs.total_registered_customers,
    COALESCE(isum.total_add_to_cart, 0) AS total_add_to_cart,
    COALESCE(ts.total_revenue, 0) AS total_revenue,
    COALESCE(tks.total_support_tickets, 0) AS total_support_tickets
FROM customer_summary cs
LEFT JOIN interaction_summary isum
    ON cs.preferred_channel = isum.preferred_channel
LEFT JOIN transaction_summary ts
    ON cs.preferred_channel = ts.preferred_channel
LEFT JOIN ticket_summary tks
    ON cs.preferred_channel = tks.preferred_channel
ORDER BY total_revenue DESC;