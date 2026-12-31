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

#wasq to fetch parent name and parent age corresponding to their 
#child name and child age?

create table family (member_id varchar(5) , name varchar(20) , age int,
parent_id varchar (5));

insert into family (member_id,name,age,parent_id)
values 
("f1","David",4,"f5"),
("f2","Carol",10,"f5"),
("f3","Michael",12,"f5"),
("f4","johnson",36,null),
("f5","Maryam",40,"f6"),
("f6","stewart",70,null),
("f7","Rohan",6,"f4"),
("f8","asha",8,"f4");

select * from family;

#wasq to fetch parent name and parent age corresponding to their 
#child name and child age?
#inner (imp)
select p.name , p.age, c.name, c.age from family p
inner join
family c on p.member_id = c.parent_id;

#left join
select p.name , p.age, c.name, c.age from family p
left join
family c on p.member_id = c.parent_id;

#right join
select p.name , p.age, c.name, c.age from family p
right join
family c on p.member_id = c.parent_id;