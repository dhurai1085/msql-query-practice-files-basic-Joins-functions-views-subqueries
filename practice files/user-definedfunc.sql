use sakila;

delimiter //
create function customername(cust_id int)
returns varchar(50)
reads sql data
begin
declare cust_name varchar(50);
select concat(first_name,' ',last_name)
into cust_name
from customer where customer_id = cust_id;
return cust_name;
end //

select customername(1);


-- finding customer average renatl amount
delimiter //
create function cust_avg_amt(cust_id int)
returns decimal(10,2)
reads sql data
begin
declare average_amount decimal(10,2);
select coalesce( avg(amount),0) into average_amount
from payment where customer_id = cust_id;
return average_amount;
end //

select customer_id, first_name, last_name, cust_avg_amt(customer_id) from customer;

-- retrieving count of customer with a product name

use sales;

select * from customers;







