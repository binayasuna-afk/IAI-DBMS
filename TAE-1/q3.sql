-- Question 2(b) / Q3 [Very Hard]: Multi-Table CTE / Cross-Channel Behavioral Analysis
WITH ChannelCustomers AS (
    SELECT 
        preferred_channel,
        COUNT(customer_id) AS total_registered_customers
    FROM 
        customers
    GROUP BY 
        preferred_channel
),
ChannelInteractions AS (
    SELECT 
        c.preferred_channel,
        COUNT(i.interaction_id) AS total_add_to_cart
    FROM 
        customers c
    LEFT JOIN 
        interactions i ON c.customer_id = i.customer_id AND i.interaction_type = 'Add to Cart'
    GROUP BY 
        c.preferred_channel
),
ChannelTransactions AS (
    SELECT 
        c.preferred_channel,
        COALESCE(SUM(t.total_amount), 0) AS total_revenue
    FROM 
        customers c
    LEFT JOIN 
        transactions t ON c.customer_id = t.customer_id
    GROUP BY 
        c.preferred_channel
),
ChannelSupport AS (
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
    COALESCE(ct.total_revenue, 0) AS total_revenue_generated,
    COALESCE(cs.total_support_tickets, 0) AS total_support_tickets_raised
FROM 
    ChannelCustomers cc
LEFT JOIN 
    ChannelInteractions ci ON cc.preferred_channel = ci.preferred_channel
LEFT JOIN 
    ChannelTransactions ct ON cc.preferred_channel = ct.preferred_channel
LEFT JOIN 
    ChannelSupport cs ON cc.preferred_channel = cs.preferred_channel
ORDER BY 
    total_revenue_generated DESC;