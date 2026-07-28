SELECT
    issue_category,
    ROUND(AVG(resolution_time_hours),2) AS avg_resolution_hours,
    ROUND(AVG(customer_satisfaction_score),2) AS avg_customer_score
FROM support_tickets
WHERE
    priority='High'
    AND resolution_status='Resolved'
GROUP BY issue_category
HAVING COUNT(ticket_id)>5;...
WHERE priority='High'
AND resolution_status='Closed'
...
WITH customer_count AS
(
SELECT
preferred_channel,
COUNT(*) AS total_customers
FROM customers
GROUP BY preferred_channel
),

cart_count AS
(
SELECT
c.preferred_channel,
COUNT(*) AS add_to_cart
FROM interactions i
JOIN customers c
ON i.customer_id=c.customer_id
WHERE i.interaction_type='Add to Cart'
GROUP BY c.preferred_channel
),

revenue AS
(
SELECT
c.preferred_channel,
SUM(t.price*t.quantity) AS total_revenue
FROM transactions t
JOIN customers c
ON t.customer_id=c.customer_id
GROUP BY c.preferred_channel
),

tickets AS
(
SELECT
c.preferred_channel,
COUNT(*) AS total_support_tickets
FROM support_tickets s
JOIN customers c
ON s.customer_id=c.customer_id
GROUP BY c.preferred_channel
)

SELECT
cc.preferred_channel,
cc.total_customers,
COALESCE(ac.add_to_cart,0) AS add_to_cart_interactions,
COALESCE(r.total_revenue,0) AS total_revenue,
COALESCE(t.total_support_tickets,0) AS support_tickets
FROM customer_count cc
LEFT JOIN cart_count ac
ON cc.preferred_channel=ac.preferred_channel
LEFT JOIN revenue r
ON cc.preferred_channel=r.preferred_channel
LEFT JOIN tickets t
ON cc.preferred_channel=t.preferred_channel
ORDER BY total_revenue DESC;
