use parks_and_recreation;

select gender, avg(salary)
from employee_demographics ed
join
employee_salary es on
ed.employee_id = es.employee_id
group by gender;

use sakila;

-- running total
select customer_id, payment_date, amount,
sum(amount) over( partition by customer_id
order by payment_date) as running_total
from payment;

-- show rental details based on rank

select title, rental_rate,
dense_rank() over(
order by rental_rate desc) as film_rating
from film ;

SELECT 
    title,
    rental_rate,

    RANK() OVER (ORDER BY rental_rate DESC) AS rank_value,

    DENSE_RANK() OVER (ORDER BY rental_rate DESC) AS dense_rank_value,

    ROW_NUMBER() OVER (ORDER BY rental_rate DESC) AS row_number_value

FROM film;

