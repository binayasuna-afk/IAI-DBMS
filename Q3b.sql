WITH revenue AS
(
    SELECT
        customer_id,
        SUM(total_amount) AS total_revenue
    FROM transactions
    GROUP BY customer_id
),

cart AS
(
    SELECT
        customer_id,
        COUNT(*) AS add_to_cart
    FROM interactions
    WHERE interaction_type = 'Add to Cart'
    GROUP BY customer_id
),

tickets AS
(
    SELECT
        customer_id,
        COUNT(*) AS total_tickets
    FROM support_tickets
    GROUP BY customer_id
)

SELECT
    c.preferred_channel,
    COUNT(DISTINCT c.customer_id) AS total_customers,
    COALESCE(SUM(cart.add_to_cart),0) AS add_to_cart_count,
    COALESCE(SUM(revenue.total_revenue),0) AS total_revenue,
    COALESCE(SUM(tickets.total_tickets),0) AS support_tickets
FROM customers c

LEFT JOIN revenue
ON c.customer_id = revenue.customer_id

LEFT JOIN cart
ON c.customer_id = cart.customer_id

LEFT JOIN tickets
ON c.customer_id = tickets.customer_id

GROUP BY c.preferred_channel

ORDER BY total_revenue DESC;

