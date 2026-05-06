use world;

select c.name as country_name, ct.name as City_name ,ct.population,cl.language
from country c
join city ct on
ct.countryCode = c.Code
join countrylanguage cl on
cl.CountryCode = c.Code
order by country_name asc, City_name;

use sakila;
select * from customer as c
left join 
rental as r on
c.customer_id = r.customer_id;

-- usig exixts

SELECT first_name, last_name
FROM customer c
WHERE EXISTS (
    SELECT 1
    FROM payment p
    WHERE p.customer_id = c.customer_id
);

-- select film title from film if only there matching in inventory

select f.title from film as f
where exists( select 1 
from inventory as iv
where
f.film_id = iv.film_id);

-- show customer that made on rental

select c.first_name,c.last_name
from customer as c
where exists( select 1 from
rental as r where
c.customer_id = r.customer_id);

