use employee_db;

create view employee_basic_info as
select employeeid,name,departmentid,
salary,city
from employees;

select employeeid,salary from employee_basic_info;

create view high_salaried_employee as
select employeeid,departmentname,salary
from employees e
join departments d on
e.departmentid = d.departmentid
where salary > 80000;

select * from high_salaried_employee;

-- creat a view for highest paid employee in each department

create or replace view high_pay_emp_department as
select d.departmentname,
max(e.salary)vhighest_salary
from departments d
join employees e on
d.departmentid = e.departmentid 
group by d.departmentname;

select * from high_pay_emp_department;

Show index from departments;
