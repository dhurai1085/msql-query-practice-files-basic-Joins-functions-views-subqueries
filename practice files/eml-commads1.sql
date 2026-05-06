use sakila;

select *from payment;

-- additional operatot
select *, amount + 0.50 as net_amount from payment;

-- slecting psyment date before specific data
select * from payment
where
payment_date between '2005-06-15' and '2005-06-18';

select * from customer;

-- selecting customer ids which is divisible by 5 using modulaus operator
select * from customer
where
customer_id % 5 = 0;
--- selecting inactive customers
select * from customer
where
address_id = 5;

-- testing logical operator
select (6>2) or (7 < 4);
select not (7<4);

-- selecting customers based on order id
select c.first_name, c.last_name from customer as c
where
store_id = 1;

-- other operators
select f.* from film as f;

select f.* from film as f 
where film_id in (2,5,7,9);

select title, description from film
where
film_id between 20 and 50;

-- like operator
select * from customer
where
first_name like ('A%');

-- finds string that ends with
select first_name from customer
where
first_name like('%an');

   



