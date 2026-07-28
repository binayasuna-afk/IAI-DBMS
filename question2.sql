use iai_dbms
select full_name , email ,city ,preferred_channel  from customers where city in ('Texas', 'California') and registration_date>='2023-01-1' order by full_name asc;

select c.customer_id , c.full_name , email , sum(t.quantity*t.price) as total_spent , count(t.transaction_id) from customers as c join transactions as t on  c.customer_id = t.transaction_id
where t.store_location = 'online' group by c.customer_id , c.full_name, c.email having total_spent>1000 and count(t.transaction_id)>=3 order by total_spent desc;
