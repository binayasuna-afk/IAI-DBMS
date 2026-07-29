(a)
SELECT
    issue_category,
    ROUND(AVG(resolution_time_hours), 2) AS avg_resolution_time_hours,
    ROUND(AVG(customer_satisfaction_score), 2) AS an_customer_satisfaction_score
FROM support_tickets
WHERE priority = 'High'
  AND status = 'Closed'
GROUP BY issue_category
HAVING COUNT(*)> 5;

(b)
WITH Channel_Customers AS (
    SELECT
        preferred_channel,
        COUNT(customer_id) AS total_customers
    FROM customers 
    GROUP BY preferred_channel
),
Channel_Cart_Interaction AS (
    SELECT
        c.preferred_channel,
        COUNT(i.interaction_id) AS total_add_to_cart
    FROM customers c 
    JOIN interactions i ON c.customer_id = t.customer_id
    GROUP BY c.preferred_channel
),
Channel_Revenue AS (
    SELECT
        c.preferred_channel,
        SUM(t.total_amount AS total_revenue
    FROM customers c 
    JOIN transactions t ON c.customer_id = st.customer_id)
    GROUP BY c.preferred_channel
FROM Channel_Customers cc 
LEFT JOIN Channel_Cart_Interactions cci ON cc.preferred_channel = cci.preferred_channel
LEFT JOIN Channel_Revenue cr ON cc.preferred_channel = cr.preferred_channel
LEFT JOIN Channel_Tickets ct ON cc.preferred_channel = ct.preferred_channel
ORDER BY total_revenue_generated DESC;
)
