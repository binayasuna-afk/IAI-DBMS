--Q3.a)--
SELECT
    issue_category,
    ROUND(AVG(resolution_time_hours),2) AS resolution_time_hours,
    ROUND(AVG(customer_satisfaction_score),2) AS customer_satisfaction_score
FROM support_tickets
WHERE priority = 'High'
AND resolution_status = 'Closed'
GROUP BY issue_category
HAVING COUNT(*) > 5;



--Q3.b)--
WITH registered_customers AS (
    SELECT
        preferred_channel,
        COUNT(*) AS total_registered_customers
    FROM customers
    GROUP BY preferred_channel
),
add_to_cart AS (
    SELECT
        c.preferred_channel,
        COUNT(*) AS total_add_to_cart
    FROM customers c
    LEFT JOIN interactions i
    ON c.customer_id = i.customer_id
    WHERE i.interaction_type = 'Add to Cart'
    GROUP BY c.preferred_channel
),
revenue AS (
    SELECT
        c.preferred_channel,
        ROUND(SUM((t.quantity * t.price) - t.discount_applied),2) AS total_revenue
    FROM customers c
    LEFT JOIN transactions t
    ON c.customer_id = t.customer_id
    GROUP BY c.preferred_channel
),
tickets AS (
    SELECT
        c.preferred_channel,
        COUNT(s.ticket_id) AS total_support_tickets
    FROM customers c
    LEFT JOIN support_tickets s
    ON c.customer_id = s.customer_id
    GROUP BY c.preferred_channel
)
SELECT
    rc.preferred_channel,
    rc.total_registered_customers,
    COALESCE(ac.total_add_to_cart,0) AS total_add_to_cart,
    COALESCE(r.total_revenue,0) AS total_revenue,
    COALESCE(t.total_support_tickets,0) AS total_support_tickets
FROM registered_customers rc
LEFT JOIN add_to_cart ac
ON rc.preferred_channel = ac.preferred_channel
LEFT JOIN revenue r
ON rc.preferred_channel = r.preferred_channel
LEFT JOIN tickets t
ON rc.preferred_channel = t.preferred_channel
ORDER BY total_revenue DESC;

