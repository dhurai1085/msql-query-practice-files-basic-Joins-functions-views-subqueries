use employee_assgt_one;

select * from employees;
select * from department;
select * from location;

-- Stage 1 — Basic SELECT (1–10)

-- 1. Show all employees.
select * from employees;

-- 2.Show employee names and salaries.
select employee_name,salary
from employees;

-- 3. Find employees with salary > 50000.
select * from employees
where salary > 50000;

-- 4. Find employees in department 3
select * from employees
where department_id = 3;

-- 4. Sort employees by salary descending.
select * from employees
order by employee_id desc;

-- 5. Show top 5 highest paid employees.
select * from employees
order by salary desc
limit 5;

-- 6. Find employees hired after 2022.
select * from employees
where hire_date > '2015-12-31';

-- 7.Show distinct department IDs.
 select distinct department_id
from employees;

-- 8. Find employees with salary between 60000 and 90000.
select employee_id,employee_name,salary
from employees
where salary between 60000 and 90000;

-- 9. Sort employees by salary descending.
select * from employees
order by salary desc;

-- 10. Count total employees.
select count(employee_id) from employees;

/* ------------- end of stage-1 ---------------- */


-- Stage 2 — Aggregations & GROUP BY (11–20)

-- 11. Average salary of all employees.
select avg(salary) from employees;

-- 12. Total salary paid by the company.
select sum(salary) from employees;

-- 13. Count employees per department.
 select department_id,count(employee_id)
from employees
group by department_id
order by department_id asc;

-- 14. Average salary per department.
select department_id, avg(salary) average_salary
from employees
group by department_id
order by department_id asc;

-- 15. Highest salary in each department.
select department_id, max(salary) highest_salary
from employees
group by department_id
order by department_id asc;

-- 16. Lowest salary in each department.
select department_id, min(salary) lowest_salary
from employees
group by department_id
order by department_id asc;

-- 17. Departments with more than 2 employees.
select department_id, count(employee_id) employee_count
from employees
group by department_id
having employee_count > 2;

-- 18. Total salary per department.
select department_id, sum(salary)
from employees
group by department_id
order by department_id;

-- 19. Average salary for employees hired after 2023
select avg(salary)average_salary
from employees
where hire_date > '2015-12-31'
order by employee_id asc;

-- 20. Department with highest average salary.
select department_id, avg(salary) average_salary 
from employees
group by department_id
order by average_salary desc
limit 1;

/* --------------- stage 2 end ---------- */

-- Stage 3 — Joins (21–30)
-- 21. Show employees with department names.
select e.employee_id,e.employee_name,d.department_id,
department_name
from employees e
left join department d on
e.department_id = d.department_id
order by department_id asc;

-- 22. Show employees with location names.
select e.employee_id,e.employee_name,
l.location_name
from employees e
left join location l on
e.location_id = l.location_id
order by e.employee_id asc;

-- 23. List all departments with employee count.
select d.department_name,count(e.employee_id) employee_count
from department d
left join
employees e on
d.department_id = e.department_id
group by department_name;

-- 24. Find employees working in "IT".
select e.employee_id,employee_name,
d.department_name
from employees e 
join department  d on
e.department_id = d.department_id
where department_name = 'IT';

-- 25. Show employees with salary above department average.
select employee_id,department_id,salary
from( select employee_id,department_id,
					salary,
                    avg(salary) over(partition by department_id)as dept_avg
                    from employees) t
                    where salary > dept_avg;

-- 26. there is no such data in my db

-- 27. Show departments with no employees.
select d.department_id,
count(e.employee_id) as emp_count  
from department d
right join employees e on
d.department_id = e.department_id
group by department_id
having emp_count = 0;

-- 28. Show employees hired after their manager. there is not data

-- 39. Find department with highest total salary.
select d.department_id , sum(e.salary)as total_salary
from department d 
join employees e on
d.department_id = e.department_id
group by department_id
order by total_salary desc
limit 1;

-- 30. Show employees working in the same department.
select e1.employee_name, e2.employee_name,
e1.department_id from employees e1
left join employees e2 on
e1.department_id = e2.department_id
where e1.employee_id < e2.employee_id
order by department_id asc;

/* -------------- Stage 3 end ----------------*/

