use employee_db;
/*1. INNER JOIN:
● List employee names, their designations, and department names where employees are assigned to a department.*/
select employeeid,name,position,departmentname
from employees e
inner join
departments d on
e.departmentid = d.departmentid;

/*2. LEFT JOIN:
● List all departments along with the total number of employees in each department, including departments with no employees.*/
select d.departmentid,d.departmentname,count(employeeid)
 from departments d
left join employees e on
e.departmentid = d.departmentid
group by d.departmentid,d.departmentname;



