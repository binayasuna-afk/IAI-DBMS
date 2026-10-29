use astha;
select issue_category, round(avg(resolution_time_hours), 2) as avg_resolution_time,
round(avg(customer_satisfaction_score), 2) as avg_satisfaction_score
from support_tickets where priority = 'High' and resolution_status = 'Resolved'
group by issue_category having count(ticket_id) > 5;

select c.preferred_channel, count(distinct c.customer_id) as registered_customers,
count(distinct case when i.interaction_type = 'add_to_cart' then i.interaction_id end) as add_to_cart,
round(sum(t.quantity * t.price), 2) as total_revenue, count(distinct s.ticket_id) 
as support_tickets from customers c left join transactions t on c.customer_id = t.customer_id
left join interactions i on c.customer_id = i.customer_id left join support_tickets s on c.customer_id = s.customer_id
group by c.preferred_channel order by total_revenue desc;

