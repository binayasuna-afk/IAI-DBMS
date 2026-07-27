USE retail_analytics;

WITH CustomerChannelSummary AS (
    SELECT 
        preferred_channel,
        COUNT(customer_id) AS total_customers
    FROM customers
    GROUP BY preferred_channel
),
TransactionSummary AS (
    SELECT 
        c.preferred_channel,
        SUM(t.amount) AS total_revenue
    FROM customers c
    JOIN transactions t ON c.customer_id = t.customer_id
    GROUP BY c.preferred_channel
),
InteractionSummary AS (
    SELECT 
        c.preferred_channel,
        COUNT(i.interaction_id) AS total_interactions
    FROM customers c
    JOIN interactions i ON c.customer_id = i.customer_id
    GROUP BY c.preferred_channel
),
TicketSummary AS (
    SELECT 
        c.preferred_channel,
        COUNT(st.ticket_id) AS total_tickets
    FROM customers c
    JOIN support_tickets st ON c.customer_id = st.customer_id
    GROUP BY c.preferred_channel
)
SELECT 
    ccs.preferred_channel,
    ccs.total_customers,
    COALESCE(ts.total_revenue, 0) AS total_revenue,
    COALESCE(ins.total_interactions, 0) AS total_interactions,
    COALESCE(tks.total_tickets, 0) AS total_tickets
FROM CustomerChannelSummary ccs
LEFT JOIN TransactionSummary ts ON ccs.preferred_channel = ts.preferred_channel
LEFT JOIN InteractionSummary ins ON ccs.preferred_channel = ins.preferred_channel
LEFT JOIN TicketSummary tks ON ccs.preferred_channel = tks.preferred_channel
ORDER BY total_revenue DESC;