use sakila;

-- film  rank based on rental_rate 

select f.title,f.rental_rate,
dense_rank() over( order by rental_rate asc)  film_rank
from film as f
order by rental_rate asc;

-- row number()
select customer_id, payment_date, amount,
row_number() over( partition by customer_id
order by payment_date asc)as row_count
from payment;

-- dense rank()
select amount,
dense_rank() over(order by amount desc)
from payment;

-- select latest payment date of customer

select customer_id, payment_date, amount
from( select customer_id,payment_date, amount,
rank() over( partition by customer_id
order by payment_date desc) as rn
from payment ) t 
group by customer_id,payment_date, amount
having  payment_date = max(payment_date)  limit 1
;




