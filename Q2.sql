use aidbms_tae1;

select full_name, email, city, preferred_channel
from customers
where state in ('California', 'Texas')
and registration_date > '2023-01-01'
order by full_name;


select c.customer_id, c.full_name, c.email,
round(sum(t.quantity * t.price), 2) as total_spent,
count(t.transaction_id) as total_transactions
from customers c
join transactions t
on c.customer_id = t.customer_id
where t.store_location = 'Online'
group by c.customer_id, c.full_name, c.email
having sum(t.quantity * t.price) > 1000
and count(t.transaction_id) >= 3
order by total_spent desc;
