use parks_and_recreation;

select first_name, last_name, 'Old man' as label
from employee_demographics
where age > 40
union
select first_name, last_name, 'old lady' as label 
from employee_demographics
where age > 40 and gender = 'female'
union
select first_name, last_name, 'High paie employee' as label 
from employee_salary
where salary > 70000 
order by first_name;