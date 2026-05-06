use parks_and_recreation;
-- retrieving empployees whos has salaru < 50000
select first_name, last_name, salary
from employee_salary
where salary < 50000;

-- select employee order by salary

select first_name, last_name,salary
from employee_salary
order by salary desc;

-- show average salary of all employees
select dept_id, avg(salary) as average_salary
from employee_salary
group by dept_id;

-- show female employee age > 30

select first_name, age
from employee_demographics
where age >= 30 and gender = 'female';

-- sorting employee by salary
select e.employee_id, e.dept_id, e.first_name,e.salary
from employee_salary as e
order by salary desc;

-- limit employee details to top 5
select e.employee_id, e.dept_id, e.first_name,e.salary
from employee_salary as e
order by salary desc
limit 5;

-- finding average salary of all employees
select avg(salary) as average_salary
from employee_salary as e;

-- total salary paid per department
select es.dept_id,pd.department_name, sum(es.salary) as totalsalary
from employee_salary as es
inner join
parks_departments as pd on  es.dept_id = pd.department_id
group by es.dept_id,pd.department_name;

-- department average salary > 60000 using having

select pd.department_name, avg(es.salary) as average_salary
from parks_departments as pd
inner join
employee_salary as es on pd.department_id = es.dept_id
group by pd.department_name
having avg(es.salary) > 60000;

-- basic joins emp_name with dept_name

select
ed.first_name, 
ed.last_name,
pd.department_name
from employee_demographics as ed
join 
employee_salary as es on ed.employee_id = es.employee_id
join
parks_departments as pd on pd.department_id = es.dept_id;

-- creating salary level using case statement

select es.first_name,
case 
when es.salary > 80000 then 'High RANGE'
when es.salary > 50000 then 'Medium range'
else 'Low'
end as Salary_Range
from employee_salary as es;

-- depatment wise salary spend

select pd.department_name, sum(es.salary)
from parks_departments as pd
join
employee_salary as es on
pd.department_id = es.dept_id
group by pd.department_name;




