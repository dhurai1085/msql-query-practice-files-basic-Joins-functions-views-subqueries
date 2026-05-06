use sakila;
select first_name,last_name
from actor
order by first_name, last_name desc;

-- order by customer_id and amount in desc
select payment_id, amount
from payment
order by payment_id, amount desc
limit 10 offset 50;

select count(distinct customer_id) from customer;

select payment_date as December_mknth_payments from payment
where  payment_date between '2005-05-01' and '2005-05-30'
order by payment_date desc;

select count(distinct category_id) from film_category;

select avg(amount) as average_amount from payment;

select min(amount), max(amount)
from payment;

select * from staff;