#self join-

select * from employees;

desc employees;

#wasq to fetch managername and their reportee_emp_name?
# inner join (imp)
select concat(m.firstname," ",m.lastname) as manager_name,
concat(e.firstname," ",e.lastname) as reportee_name
from employees m inner join employees e on m.employeeNumber = e.reportsTo;

#left join
select concat(m.firstname," ",m.lastname) as manager_name,
concat(e.firstname," ",e.lastname) as reportee_name
from employees m left join employees e on m.employeeNumber = e.reportsTo;

#right join
select concat(m.firstname," ",m.lastname) as manager_name,
concat(e.firstname," ",e.lastname) as reportee_name
from employees m right join employees e on m.employeeNumber = e.reportsTo;