use parks_and_recreation;

-- select departent wise total salary > 200000

select pd.department_name, sum(es.salary) as average_salary
from parks_departments as pd
inner join
employee_salary as es on
pd.department_id = es.dept_id
group by pd.department_name
having sum(es.salary) > 200000;

-- Senior Employees Per Department

select pd.department_name, count(ed.employee_id)
from parks_departments as pd
inner join
employee_salary as es on
pd.department_id = es.dept_id
inner join
employee_demographics as ed on
ed.employee_id = es.employee_id
where ed.age > 40
group by pd.department_name;

-- Salary Band Report

select
concat(ed.first_name,' ',ed.last_name) as full_name, pd.department_name,es.salary,
case
when es.salary > 80000 then 'Executive'
when es.salary > 60000 then 'senior'
else 'Junior'
end as salary_band
from employee_demographics as ed
inner join
employee_salary as es on
es.employee_id = ed.employee_id
inner join
parks_departments as pd on
pd.department_id = es.dept_id;

-- Gender Salary Comparison

select ed.gender , avg(es.salary) as average_salary
from employee_demographics as ed
inner join
employee_salary as es on 
ed.employee_id = es.employee_id
group by ed.gender;


















