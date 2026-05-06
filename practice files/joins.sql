use parks_and_recreation;

-- INNER JOIN
select es.first_name,es.last_name,ed.age,ed.gender
from employee_demographics as ed
inner join	employee_salary as es
on ed.employee_id = es.employee_id;

-- outer join - right
select *
from employee_demographics as ed
right join employee_salary as es 
on ed.employee_id = es.employee_id;