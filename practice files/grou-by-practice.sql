use parks_and_recreation;

-- total employees per department

select pd.department_name, count(es.employee_id)
from parks_departments as pd
inner join
employee_salary as es on
es.dept_id = pd.department_id
group by pd.department_name;

-- average salary per department
select pd.department_name, avg(es.salary) as average_salary
from parks_departments as pd
inner join
employee_salary as es on
es.dept_id = pd.department_id
group by pd.department_name;

-- count employees by gender
select ed.gender , avg(es.salary)
from employee_demographics as ed
inner join
employee_salary as es on
ed.employee_id = es.employee_id
group by ed.gender;

-- maximum salart by department
select pd.department_id, pd.department_name,max(es.salary)
from parks_departments as pd
inner join
employee_salary as es on
es.dept_id = pd.department_id
group by pd.department_id;

-- department with more than 5 emp

select pd.department_name , count(es.employee_id) as emp_count
from parks_departments as pd
join
employee_salary as es on
pd.department_id = es.dept_id
group by pd.department_name
having count(es.employee_id)>5;

-- department where avg salary > 60000

select pd.department_name, avg(es.salary) as dept_average_salary
from parks_departments as pd
join
employee_salary as es on
pd.department_id = es.dept_id
group by pd.department_name
having avg(es.salary)>60000;

-- genders where average age > 35

select ed.gender,  count(ed.gender) as emp_age_over_35
from employee_demographics as ed
group by ed.gender
having avg(ed.age)> 35;

-- department name with total salary paid

select pd.department_name, sum(es.salary)
from parks_departments as pd
join
employee_salary as es on
pd.department_id = es.dept_id
group by pd.department_name;

-- department name, avg salry, higjest salary
select pd.department_name, avg(es.salary) as average_salary,
max(es.salary) as Highest_salary_paid
from parks_departments as pd
join
employee_salary as es on
pd.department_id = es.dept_id
group by pd.department_name;

-- which gender earn more on average salary
select ed.gender, avg(es.salary) as average_salary
from employee_demographics as ed
join 
employee_salary as es on
ed.employee_id = es.employee_id
group by ed.gender;

-- show department name where min salary>30000 and avg_sal>50000

select es.dept_id, pd.department_name, min(es.salary)as Minimum_salary
from employee_salary as es
join
parks_departments as pd on
es.dept_id = pd.department_id
group by es.dept_id
having min(es.salary) > 30000 and avg(es.salary)>50000;





