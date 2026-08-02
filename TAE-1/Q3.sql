use aidbms_tae1;

select issue_category,
round(avg(resolution_time_hours), 2) as avg_resolution_time,
round(avg(customer_satisfaction_score), 2) as avg_satisfaction_score
from support_tickets
where priority = 'High'
and resolution_status = 'Closed'
group by issue_category
having count(*) > 5;


with customer_count as (
    select preferred_channel, count(*) as total_customers
    from customers
    group by preferred_channel
),
cart_count as (
    select c.preferred_channel, count(*) as total_add_to_cart
    from customers c
    join interactions i
    on c.customer_id = i.customer_id
    where i.interaction_type = 'Add to Cart'
    group by c.preferred_channel
),
revenue as (
    select c.preferred_channel,
    sum(t.quantity * t.price) as total_revenue
    from customers c
    join transactions t
    on c.customer_id = t.customer_id
    group by c.preferred_channel
),
ticket_count as (
    select c.preferred_channel, count(*) as total_tickets
    from customers c
    join support_tickets s
    on c.customer_id = s.customer_id
    group by c.preferred_channel
)

select cc.preferred_channel,
cc.total_customers,
coalesce(ac.total_add_to_cart, 0) as total_add_to_cart,
round(coalesce(r.total_revenue, 0), 2) as total_revenue,
coalesce(tc.total_tickets, 0) as total_tickets
from customer_count cc
left join cart_count ac
on cc.preferred_channel = ac.preferred_channel
left join revenue r
on cc.preferred_channel = r.preferred_channel
left join ticket_count tc
on cc.preferred_channel = tc.preferred_channel
order by total_revenue desc;

