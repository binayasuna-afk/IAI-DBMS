select count( priority) as ticket , avg(resolution_time_hours) as avg_resolution_time , avg(customer_satisfaction_score) as avg_satisfaction_score , issue_category, priority, resolution_status from support_tickets
where priority = 'High' and resolution_status = 'Closed' group by issue_category having ticket>5 ;


select c.preferred_channel , round(sum(price*quantity),2) as total_revenue , count(distinct c.customer_id) as total_registered_customer , count(distinct i.interaction_id) as add_to_cart_count , count(distinct s.ticket_id) as total_support_tickets 
from customers  as c left join interactions  as i on c.customer_id = i.customer_id and i.interaction_type = 'Add to Cart' left join transactions as t on c.customer_id = t.customer_id 
left join support_tickets as s on c.customer_id = s.customer_id group by preferred_channel order by total_revenue desc; 

