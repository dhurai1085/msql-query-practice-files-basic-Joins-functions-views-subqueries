use sakila;

-- shou titles and release_year from film table

select title,release_year
from film;

-- show rental_rate
select title, rental_rate
from film
where rental_rate > 2.99
order by rental_rate desc;

-- using customers and films table
-- show first_name last_name based on store_id
select first_name, last_name, concat(first_name,' ',last_name) as full_name
from customer
where store_id = 1 and active = 1;

-- show title where rating is pg or g and length btwn 60 and 120 mins
select title,rating, length
from film 
where (rating = 'pg' or rating = 'g') and
(length between 60 and 120)
order by length desc;

-- show total payments in payment table
select count(payment_id) from payment;

-- show the average rental_rate
select avg(rental_rate) from film;

select date(payment_date), count(payment_id)
from payment
group by date(payment_date);




