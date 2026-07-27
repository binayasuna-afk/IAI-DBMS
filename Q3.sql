USE retail_analytics;

SELECT
    issue_category,
    ROUND(AVG(resolution_time_hours), 2)       AS avg_resolution_time_hours,
    ROUND(AVG(customer_satisfaction_score), 2) AS avg_customer_satisfaction_score,
    COUNT(*)                                    AS high_priority_ticket_count
FROM support_tickets
WHERE priority = 'High'
  AND resolution_status = 'Resolved'
GROUP BY issue_category
HAVING COUNT(*) > 5
ORDER BY avg_resolution_time_hours DESC;


WITH customer_counts AS (
    SELECT preferred_channel, COUNT(*) AS total_registered_customers
    FROM customers
    WHERE preferred_channel IS NOT NULL
    GROUP BY preferred_channel
),
cart_interactions AS (
    SELECT c.preferred_channel, COUNT(*) AS add_to_cart_count
    FROM interactions i
    JOIN customers c ON c.customer_id = i.customer_id
    WHERE i.interaction_type = 'add_to_cart'
      AND c.preferred_channel IS NOT NULL
    GROUP BY c.preferred_channel
),
revenue AS (
    SELECT c.preferred_channel, SUM(t.quantity * t.price) AS total_revenue
    FROM transactions t
    JOIN customers c ON c.customer_id = t.customer_id
    WHERE c.preferred_channel IS NOT NULL
    GROUP BY c.preferred_channel
),
tickets AS (
    SELECT c.preferred_channel, COUNT(*) AS total_support_tickets
    FROM support_tickets st
    JOIN customers c ON c.customer_id = st.customer_id
    WHERE c.preferred_channel IS NOT NULL
    GROUP BY c.preferred_channel
)
SELECT
    cc.preferred_channel,
    cc.total_registered_customers,
    COALESCE(ci.add_to_cart_count, 0)        AS total_add_to_cart_interactions,
    ROUND(COALESCE(r.total_revenue, 0), 2)   AS total_revenue,
    COALESCE(tk.total_support_tickets, 0)    AS total_support_tickets
FROM customer_counts cc
LEFT JOIN cart_interactions ci ON ci.preferred_channel = cc.preferred_channel
LEFT JOIN revenue r            ON r.preferred_channel  = cc.preferred_channel
LEFT JOIN tickets tk           ON tk.preferred_channel = cc.preferred_channel
ORDER BY total_revenue DESC;