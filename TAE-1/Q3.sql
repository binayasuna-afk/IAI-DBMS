-- Q3 (a) Support Metrics & Category Filtering
SELECT 
    issue_category,
    ROUND(AVG(resolution_time_hours), 2) AS avg_resolution_time_hours,
    ROUND(AVG(customer_satisfaction_score), 2) AS avg_customer_satisfaction_score
FROM 
    support_tickets
WHERE 
    priority = 'High' 
    AND status = 'Closed'
GROUP BY 
    issue_category
HAVING 
    COUNT(ticket_id) > 5;

-- Q3 (b) Multi-Table CTE / Cross-Channel Behavioral Analysis
WITH CustomerCounts AS (
    SELECT 
        preferred_channel,
        COUNT(customer_id) AS total_registered_customers
    FROM 
        customers
    GROUP BY 
        preferred_channel
),
CartInteractions AS (
    SELECT 
        c.preferred_channel,
        COUNT(i.interaction_id) AS total_add_to_cart
    FROM 
        customers c
    LEFT JOIN 
        interactions i ON c.customer_id = i.customer_id 
                       AND i.activity_type = 'Add to Cart'
    GROUP BY 
        c.preferred_channel
),
RevenueData AS (
    SELECT 
        c.preferred_channel,
        COALESCE(SUM(t.amount), 0) AS total_revenue
    FROM 
        customers c
    LEFT JOIN 
        transactions t ON c.customer_id = t.customer_id
    GROUP BY 
        c.preferred_channel
),
TicketCounts AS (
    SELECT 
        c.preferred_channel,
        COUNT(st.ticket_id) AS total_support_tickets
    FROM 
        customers c
    LEFT JOIN 
        support_tickets st ON c.customer_id = st.customer_id
    GROUP BY 
        c.preferred_channel
)
SELECT 
    cc.preferred_channel,
    cc.total_registered_customers,
    COALESCE(ci.total_add_to_cart, 0) AS total_add_to_cart_interactions,
    COALESCE(rd.total_revenue, 0) AS total_revenue_generated,
    COALESCE(tc.total_support_tickets, 0) AS total_support_tickets_raised
FROM 
    CustomerCounts cc
LEFT JOIN 
    CartInteractions ci ON cc.preferred_channel = ci.preferred_channel
LEFT JOIN 
    RevenueData rd ON cc.preferred_channel = rd.preferred_channel
LEFT JOIN 
    TicketCounts tc ON cc.preferred_channel = tc.preferred_channel
ORDER BY 
    total_revenue_generated DESC;