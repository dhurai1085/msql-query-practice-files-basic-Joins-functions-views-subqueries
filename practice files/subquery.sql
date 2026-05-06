use parks_and_recreation;

-- show employee salary > company overall average sa;ary
select employee_id, salary
from employee_salary
where salary >
			( select avg(salary) from
				employee_salary);
                
-- Highest Salary in Company
select employee_id, salary
from employee_salary
where salary = 
		( select max(salary) from employee_salary);

-- Older Than Average Age
select employee_id, age
from employee_demographics
       where age >( select avg(age)
		from employee_demographics);
        
-- Department Above Company Average
select dept_id,avg(salary)
from employee_salary
group by dept_id
having avg(salary) > 
( select avg(salary) from employee_salary);

-- show employees whos salary > avg nad < highest salary

select employee_id, salary
from employee_salary
where (salary > ( select avg(salary) from employee_salary) and
		salary <( select max(salary) from employee_salary));
	
    SELECT employee_id, salary
FROM employee_salary
WHERE salary = (
        SELECT MIN(salary)
        FROM employee_salary
        WHERE salary > (
                SELECT MIN(salary)
                FROM employee_salary
        )
);

-- select the youngest emp in the department



