-- (a)->

    SELECT
        issue_category,
        ROUND(AVG(resolution_time_hours), 2) AS resolution_time_hours,
        ROUND(AVG(customer_satisfaction_score), 2) AS customer_satisfaction_score
    FROM support_tickets
    WHERE priority = 'High'
    AND resolution_status = 'Closed'
    GROUP BY issue_category
    HAVING COUNT(ticket_id) > 5;

-- (b)->

    WITH customer_count AS (
        SELECT
            preferred_channel,
            COUNT(*) AS total_customers
        FROM customers
        GROUP BY preferred_channel
    ),

    interaction_count AS (
        SELECT
            c.preferred_channel,
            COUNT(i.interaction_id) AS add_to_cart
        FROM customers c
        LEFT JOIN interactions i
        ON c.customer_id = i.customer_id
        WHERE i.interaction_type = 'Add to Cart'
        GROUP BY c.preferred_channel
    ),

    revenue_count AS (
        SELECT
            c.preferred_channel,
            SUM(t.quantity * t.price) AS total_revenue
        FROM customers c
        LEFT JOIN transactions t
        ON c.customer_id = t.customer_id
        GROUP BY c.preferred_channel
    ),

    ticket_count AS (
        SELECT
            c.preferred_channel,
            COUNT(s.ticket_id) AS total_tickets
        FROM customers c
        LEFT JOIN support_tickets s
        ON c.customer_id = s.customer_id
        GROUP BY c.preferred_channel
    )

    SELECT
        cc.preferred_channel,
        cc.total_customers,
        IFNULL(ic.add_to_cart,0) AS add_to_cart_interactions,
        IFNULL(rc.total_revenue,0) AS total_revenue,
        IFNULL(tc.total_tickets,0) AS total_support_tickets
    FROM customer_count cc
    LEFT JOIN interaction_count ic
    ON cc.preferred_channel = ic.preferred_channel
    LEFT JOIN revenue_count rc
    ON cc.preferred_channel = rc.preferred_channel
    LEFT JOIN ticket_count tc
    ON cc.preferred_channel = tc.preferred_channel
    ORDER BY total_revenue DESC;