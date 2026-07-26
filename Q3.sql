-- a) Support Metrics & Category Filtering
select 
    issue_category, 
    round(avg(resolution_time_hours), 2) as avg_resolution_time, 
    round(avg(customer_satisfaction_score), 2) as avg_satisfaction_score
from `support_tickets`
where priority = 'High' and resolution_status = 'Closed'
group by issue_category
having count(ticket_id) > 5;

-- b) Multi-Table CTE for Cross-Channel Behavioral Analysis
WITH Channel_Customers AS (
    SELECT preferred_channel, COUNT(customer_id) AS total_customers
    FROM `customers`
    GROUP BY preferred_channel),

Channel_Interactions AS (
    SELECT c.preferred_channel, COUNT(i.interaction_id) AS total_add_to_cart
    FROM `customers` c
    LEFT JOIN `interactions` i 
        ON c.customer_id = i.customer_id 
        AND i.interaction_type = 'Add to Cart'
    GROUP BY c.preferred_channel
),
Channel_Revenue AS (
    SELECT c.preferred_channel, sum(t.quantity * t.price) AS total_revenue
    FROM `customers` c
    LEFT JOIN `transactions` t ON c.customer_id = t.customer_id
    GROUP BY c.preferred_channel
),
Channel_Support AS (
    SELECT c.preferred_channel, count(s.ticket_id) AS total_tickets
    FROM `customers` c
    LEFT JOIN `support_tickets` s ON c.customer_id = s.customer_id
    GROUP BY c.preferred_channel
)
SELECT 
    cc.preferred_channel,
    cc.total_customers,
    COALESCE(ci.total_add_to_cart, 0) as total_add_to_cart,
    COALESCE(cr.total_revenue, 0) as total_revenue,
    COALESCE(cs.total_tickets, 0) as total_tickets
FROM Channel_Customers cc
LEFT JOIN Channel_Interactions ci ON cc.preferred_channel = ci.preferred_channel
LEFT JOIN Channel_Revenue cr ON cc.preferred_channel = cr.preferred_channel
LEFT JOIN Channel_Support cs ON cc.preferred_channel = cs.preferred_channel
ORDER BY total_revenue DESC;