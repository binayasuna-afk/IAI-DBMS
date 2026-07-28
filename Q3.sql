SELECT
    issue_category,
    ROUND(AVG(resolution_time_hours), 2) AS avg_resolution_time,
    ROUND(AVG(customer_satisfaction_score), 2) AS avg_satisfaction_score
FROM support_tickets
WHERE
    resolution_status = 'Closed'
    AND priority = 'High'
GROUP BY
    issue_category
HAVING
    COUNT(*) > 5;


SELECT
    pc.preferred_channel,
    pc.total_customers,
    COALESCE(ac.total_add_to_cart, 0) AS total_add_to_cart,
    COALESCE(rv.total_revenue, 0) AS total_revenue,
    COALESCE(st.total_tickets, 0) AS total_tickets
FROM
(
    SELECT
        preferred_channel,
        COUNT(customer_id) AS total_customers
    FROM customers
    GROUP BY preferred_channel
) AS pc

LEFT JOIN
(
    SELECT
        c.preferred_channel,
        COUNT(i.interaction_id) AS total_add_to_cart
    FROM customers AS c
    LEFT JOIN interactions AS i
        ON c.customer_id = i.customer_id
       AND i.interaction_type = 'Add to Cart'
    GROUP BY c.preferred_channel
) AS ac
ON pc.preferred_channel = ac.preferred_channel

LEFT JOIN
(
    SELECT
        c.preferred_channel,
        SUM(t.price * t.quantity) AS total_revenue
    FROM customers AS c
    LEFT JOIN transactions AS t
        ON c.customer_id = t.customer_id
    GROUP BY c.preferred_channel
) AS rv
ON pc.preferred_channel = rv.preferred_channel

LEFT JOIN
(
    SELECT
        c.preferred_channel,
        COUNT(s.ticket_id) AS total_tickets
    FROM customers AS c
    LEFT JOIN support_tickets AS s
        ON c.customer_id = s.customer_id
    GROUP BY c.preferred_channel
) AS st
ON pc.preferred_channel = st.preferred_channel

ORDER BY
    total_revenue DESC;