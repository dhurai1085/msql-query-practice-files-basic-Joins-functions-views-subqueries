use parks_and_recreation;

-- return highest paying department (avg_salary)
select pd.department_name,avg(es.salary) as average_salary
from parks_departments as pd
join
employee_salary as es on
pd.department_id = es.dept_id
group by pd.department_name
order by average_salary desc
limit 1; 

-- Department Salary Spread
select pd.department_name, 
max(es.salary) as maximum_salary,
min(es.salary) as minimum_salary,
max(es.salary)-min(es.salary) as Salary_diff
from parks_departments as pd
join
employee_salary as es on
pd.department_id = es.dept_id
group by pd.department_name;



