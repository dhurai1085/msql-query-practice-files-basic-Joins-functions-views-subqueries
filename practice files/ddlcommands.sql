-- creating a database
create database sales;
use  sales;

create table products (
product_id int,
product_name varchar(100) unique,
price decimal(10,2) not null check(price > 0),
stock_quantity int check(stock_quantity > 0),
primary key(product_id)
);

create table customers(
customer_id int,
first_name varchar(30) not null,
last_name varchar(30),
gender enum('M','F'),
primary key(customer_id)
);

create table orders(
order_id int,
product_id int,
customer_id int,
order_date date default(current_date),
primary key(order_id),
foreign key(product_id) references products(product_id),
foreign key(customer_id) references customers(customer_id)
);

-- adding a column to order table using ALTER
alter table orders
add column total_amount decimal(10,2);

-- altering customer table by adding columns
alter table customers
add(email varchar(30) not null,
phone_numnber varchar(15));

-- adding constrains using alter
alter table customers
add constraint ph_no unique (phone_numnber);

-- ALWET TABLE - DROP
alter table customers
drop last_name;

alter table customers
drop constraint ph_no;

-- ALTER TABLE - MODIFY
alter table customers
modify email varchar(50);

-- ALTER TABLE - RENAME
alter table customers
rename column email to email_id;