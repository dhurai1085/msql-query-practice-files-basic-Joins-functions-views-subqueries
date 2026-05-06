select * from sakila.actor;

use sakila;

select * from actor;

select * from film;

select title,release_year,length,rating from film;

select distinct length from film;

-- filtering with where clause

select title from film
where
length > 90 ;

-- order by column name
select title,length from film order by length desc;

-- limit by rows
select * from country  order by country asc limit 10;

use sales;
-- insert a row into table
insert into customers
values(1001,'Karthikeyan','M','dskarthi85@gmail.com','7539906870');

select * from customers
where
customer_id = 1001;
