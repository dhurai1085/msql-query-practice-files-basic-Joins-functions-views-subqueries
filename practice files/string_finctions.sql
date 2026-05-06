use parks_and_recreation;

select first_name, upper(last_name),length(first_name)
from employee_demographics
order by 3;

-- left, right, substring
select first_name,
left(first_name,3),
right(first_name,2),
substring(first_name,3,2)
from employee_demographics;

-- REPLACE
select first_name, replace(first_name, 'A','Z')
from employee_demographics;

-- locate
select locate('e','karthikeyan');

-- concat
select first_name, last_name,
concat(first_name," ",last_name) as full_name
from employee_demographics;

-- case statement
select first_name,last_name, age,
case
	when age >= 40  then 'adult' 
    else 'young'
    end as age_group    
    from employee_demographics
    order by age ;
    
    -- salray increment by 5% AND 7%
    
    select FIRST_NAME,LAST_NAME, salary,
    case 
    when salary < 50000 then salary * 1.05
    when salary >  50000 then salary * 1.07
    end as new_salary,
    case 
    when dept_id = 6 then salary * .10
    end as Bonus
    from employee_salary;
    