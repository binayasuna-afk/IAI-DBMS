WITH cust_count AS (
    SELECT preferred_channel, COUNT(*) AS total_customers 
    FROM customers 
    GROUP BY preferred_channel
),
cart_interactions AS (
    SELECT c.preferred_channel, COUNT(i.interaction_id) AS total_add_to_cart 
    FROM customers c 
    LEFT JOIN interactions i ON c.customer_id = i.customer_id 
    WHERE i.interaction_type = 'Add to Cart' 
    GROUP BY c.preferred_channel
),
rev_data AS (
    SELECT c.preferred_channel, SUM(t.quantity * t.price) AS total_revenue 
    FROM customers c 
    LEFT JOIN transactions t ON c.customer_id = t.customer_id 
    GROUP BY c.preferred_channel
),
tickets_data AS (
    SELECT c.preferred_channel, COUNT(s.ticket_id) AS total_tickets 
    FROM customers c 
    LEFT JOIN support_tickets s ON c.customer_id = s.customer_id 
    GROUP BY c.preferred_channel
)
SELECT 
    cc.preferred_channel,
    COALESCE(cc.total_customers, 0) AS total_customers,
    COALESCE(ci.total_add_to_cart, 0) AS total_add_to_cart,
    ROUND(COALESCE(rd.total_revenue, 0), 2) AS total_revenue,
    COALESCE(td.total_tickets, 0) AS total_tickets
FROM cust_count cc
LEFT JOIN cart_interactions ci ON cc.preferred_channel = ci.preferred_channel
LEFT JOIN rev_data rd ON cc.preferred_channel = rd.preferred_channel
LEFT JOIN tickets_data td ON cc.preferred_channel = td.preferred_channel
ORDER BY total_revenue DESC;