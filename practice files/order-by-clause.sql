use parks_and_recreation;

select * from employee_demographics;

select * from employee_salary;

select * from parks_departments;

select es.salary from employee_salary as es
where es.dept_id = 1;

select first_name, last_name from employee_salary
where salary <= 40000;

select * from employee_demographics
where gender != 'female' and birth_date > 1985-01-01;

select gender, avg(age) from employee_demographics
group by gender;

select dept_id,avg(salary) as avg_salary
 from employee_salary
group by dept_id
order by dept_id desc;

select gender, avg(age)
from employee_demographics
group by gender
having avg(age)>40;

SELECT gender, AVG(age) as avg_age
FROM employee_demographics
WHERE age > 20
GROUP BY gender
HAVING AVG(age) > 30
ORDER BY AVG(age) DESC
LIMIT 5;

