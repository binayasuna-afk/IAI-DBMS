SELECT 
    issue_category,
    ROUND(AVG(resolution_time_hours), 2) AS avg_resolution_time,
    ROUND(AVG(customer_satisfaction_score), 2) AS avg_satisfaction_score
FROM support_tickets
WHERE priority = 'High' 
  AND resolution_status = 'Closed'
GROUP BY issue_category
HAVING COUNT(ticket_id) > 5;


WITH ChannelList AS (
    SELECT DISTINCT preferred_channel 
    FROM customers
),
CustCount AS (
    SELECT preferred_channel, COUNT(customer_id) AS total_customers
    FROM customers
    GROUP BY preferred_channel
),
CartCount AS (
    SELECT c.preferred_channel, COUNT(i.interaction_id) AS total_add_to_cart
    FROM customers c
    JOIN interactions i ON c.customer_id = i.customer_id
    WHERE i.activity_type = 'Add to Cart'
    GROUP BY c.preferred_channel
),
RevenueCount AS (
    SELECT c.preferred_channel, SUM(t.total_amount) AS total_revenue
    FROM customers c
    JOIN transactions t ON c.customer_id = t.customer_id
    GROUP BY c.preferred_channel
),
TicketCount AS (
    SELECT c.preferred_channel, COUNT(st.ticket_id) AS total_support_tickets
    FROM customers c
    JOIN support_tickets st ON c.customer_id = st.customer_id
    GROUP BY c.preferred_channel
)
SELECT 
    ch.preferred_channel,
    COALESCE(cc.total_customers, 0) AS total_registered_customers,
    COALESCE(ca.total_add_to_cart, 0) AS total_add_to_cart_interactions,
    COALESCE(rc.total_revenue, 0.00) AS total_revenue_generated,
    COALESCE(tc.total_support_tickets, 0) AS total_support_tickets_raised
FROM ChannelList ch
LEFT JOIN CustCount cc ON ch.preferred_channel = cc.preferred_channel
LEFT JOIN CartCount ca ON ch.preferred_channel = ca.preferred_channel
LEFT JOIN RevenueCount rc ON ch.preferred_channel = rc.preferred_channel
LEFT JOIN TicketCount tc ON ch.preferred_channel = tc.preferred_channel
ORDER BY total_revenue_generated DESC;