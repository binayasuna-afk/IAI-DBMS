-- TAE-I: Integrating AI with DBMS
-- Name: Mustafa Ali
-- Roll Number: B26
-- Question 3

USE retail_customer_analytics;

-- Q3(a): Average support metrics for closed, high-priority tickets.

SELECT
    issue_category,
    ROUND(AVG(resolution_time_hours), 2) AS average_resolution_hours,
    ROUND(AVG(customer_satisfaction_score), 2)
        AS average_satisfaction_score
FROM support_tickets
WHERE priority = 'High'
  AND resolution_status = 'Closed'
GROUP BY issue_category
HAVING COUNT(*) > 5
ORDER BY issue_category ASC;


-- Q3(b): Cross-channel behavioural analysis using CTEs.
-- Each table is aggregated separately to avoid duplicated totals
-- caused by joining multiple one-to-many tables directly.

WITH customer_summary AS (
    SELECT
        preferred_channel,
        COUNT(*) AS total_registered_customers
    FROM customers
    GROUP BY preferred_channel
),

cart_summary AS (
    SELECT
        c.preferred_channel,
        COUNT(i.interaction_id) AS total_add_to_cart_interactions
    FROM customers AS c
    INNER JOIN interactions AS i
        ON i.customer_id = c.customer_id
    WHERE i.interaction_type = 'Add to Cart'
    GROUP BY c.preferred_channel
),

revenue_summary AS (
    SELECT
        c.preferred_channel,
        SUM(t.quantity * t.price) AS total_revenue
    FROM customers AS c
    INNER JOIN transactions AS t
        ON t.customer_id = c.customer_id
    GROUP BY c.preferred_channel
),

ticket_summary AS (
    SELECT
        c.preferred_channel,
        COUNT(s.ticket_id) AS total_support_tickets
    FROM customers AS c
    INNER JOIN support_tickets AS s
        ON s.customer_id = c.customer_id
    GROUP BY c.preferred_channel
)

SELECT
    cs.preferred_channel,
    cs.total_registered_customers,
    COALESCE(ct.total_add_to_cart_interactions, 0)
        AS total_add_to_cart_interactions,
    ROUND(COALESCE(rs.total_revenue, 0), 2)
        AS total_revenue,
    COALESCE(ts.total_support_tickets, 0)
        AS total_support_tickets
FROM customer_summary AS cs
LEFT JOIN cart_summary AS ct
    ON ct.preferred_channel = cs.preferred_channel
LEFT JOIN revenue_summary AS rs
    ON rs.preferred_channel = cs.preferred_channel
LEFT JOIN ticket_summary AS ts
    ON ts.preferred_channel = cs.preferred_channel
ORDER BY total_revenue DESC;
