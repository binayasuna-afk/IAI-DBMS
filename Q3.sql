USE customer_analytics;

-- Q3 (a)
SELECT 
    issue_category,
    ROUND(AVG(resolution_time_hours), 2) AS avg_resolution_time,
    ROUND(AVG(customer_satisfaction_score), 2) AS avg_satisfaction_score
FROM support_tickets
WHERE priority = 'High'
  AND ticket_status = 'Closed'
GROUP BY issue_category
HAVING COUNT(ticket_id) > 5;

-- Q3 (b)
WITH CustomerCounts AS (
    SELECT preferred_channel, COUNT(customer_id) AS total_customers
    FROM customers
    GROUP BY preferred_channel
),
InteractionCounts AS (
    SELECT c.preferred_channel, COUNT(i.interaction_id) AS total_add_to_cart
    FROM customers c
    LEFT JOIN interactions i ON c.customer_id = i.customer_id AND i.interaction_type = 'Add to Cart'
    GROUP BY c.preferred_channel
),
TransactionTotals AS (
    SELECT c.preferred_channel, COALESCE(SUM(t.total_amount), 0) AS total_revenue
    FROM customers c
    LEFT JOIN transactions t ON c.customer_id = t.customer_id
    GROUP BY c.preferred_channel
),
TicketCounts AS (
    SELECT c.preferred_channel, COUNT(s.ticket_id) AS total_tickets
    FROM customers c
    LEFT JOIN support_tickets s ON c.customer_id = s.customer_id
    GROUP BY c.preferred_channel
)
SELECT 
    cc.preferred_channel,
    cc.total_customers,
    ic.total_add_to_cart,
    tt.total_revenue,
    tc.total_tickets
FROM CustomerCounts cc
LEFT JOIN InteractionCounts ic ON cc.preferred_channel = ic.preferred_channel
LEFT JOIN TransactionTotals tt ON cc.preferred_channel = tt.preferred_channel
LEFT JOIN TicketCounts tc ON cc.preferred_channel = tc.preferred_channel
ORDER BY tt.total_revenue DESC;