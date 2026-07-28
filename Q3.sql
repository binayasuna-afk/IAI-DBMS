-- Q3 a) support metrics & category filtering
SELECT
	issue_category,
	ROUND(AVG(resolution_time_hours), 2) AS avg_resolution_time_hours,
	ROUND(AVG(customer_satisfaction_score), 2) As avg_customer_satisfaction_score
FROM support_tickets
WHERE priority = 'High'
	AND status = 'Closed'
GROUP BY issue_category
HAVING COUNT(*) > 5;

--Q3 b) Multi-Table CTE / Cross-Channel Behavioral Analysis
WITH Channel_customers AS (
	SELECT
	    preferred_channel,
	    COUNT(customer_id) As total_customers
	FROM customers 
	GROUP BY preferred_channel
),
Channel_Cart_Interactions As (
	SELECT
	    c.preferred_channel,
	    COUNT(i.interaction_id) As total_add_to_cart
	FROM customers c
	JOIN transactions t ON c.customer_id = t.customer_id
	GROUP BY c.preferred_channel
),
Channel_Tickets AS (
	SELECT
	    c.preferred_channel,
	    COUNT(st.ticket st ON c.customer_id = st.customer_id
	FROM customers c
	JOIN support_tickets st ON c.customer_id = st.customer_id
	GROUP BY c.preferred_channel
)
SELECT
	cc.preferred_channel,
	COALESCE(cc.total_-customers, 0) As total_registered_customers,
	COALESCE(cci.total_add_to_cart, 0) AS total_add_to_cart_interactions,
	COALESCE(ROUND(cr.total_revenue, 2),0.00) AS total_revenue_generated,
	COALESCE(ct.total_tickets, 0) AS total_support_tickets_raised
FROM Channel_Customers cc
LEFT JOIN Channel_Cart_Intersactions cci ON cc.preferred_channel = cci.preferred_channel
LEFT JOIN Channel_Revenue cr On cc.preferred_channel = cr.preferred_channel
LEFT JOIN Channel_Tickets ct On cc.preferred_channel = ct.preferred_channel
ORDER BY total_revenue_generated DESC;























