select * from customers;
select * from orders;

create database db_joins;

use db_joins;

create table table1(id int);

create table table2(id int);

insert into table1(id) values
(1),(1),(1),(2),(3),(3),(3),(null);

insert into table2(id) values
(1),(1),(2),(4),(null),(null);

select * from table1;
select * from table2;

#cross = 48
#syntax
#select columnlist from table1name cross join table2name;

select * from table1 cross join table2;

#count
select count(*) from table1 cross join table2;
#note - cross join with common column condition cross join behaves like inner join.
select count(*) from table1 t1 inner join table2 t2 ON t1.id=t2.id;

#inner join

#syntax
#select columnlist from table1name join/ innerjoin table2name ON 
#commoncolumn condition; 

select * from table1 t1 inner join table2 t2 on t1.id = t2.id;

#count
select count(*) from table1 t1 inner join table2 t2 on t1.id = t2.id;
#note - inner join with NO common column condition inner join behaves like cross join.
select count(*) from table1 inner join table2;

# left join - inner join + remaining value of left table
select * from table1 t1 left join table2 t2 on t1.id = t2.id;

#left exclusive join
select * from table1 t1 left join table2 t2 on t1.id = t2.id
where t2.id is null;

#count
select count(*) from table1 t1 left join table2 t2 on t1.id = t2.id
where t2.id is null;

#right join - inner join + remaining value of right table
select * from table1 t1 right join table2 t2 on t1.id = t2.id;

#right exclusive join
select * from table1 t1 right join table2 t2 on t1.id = t2.id
where t1.id is null;
#count
select count(*) from table1 t1 right join table2 t2 on t1.id = t2.id
where t1.id is null;


#full join
#inner join + remaining value of left table + remaining value of right table

#left join union all right exclusive join

select * from table1 t1 left join table2 t2 on t1.id=t2.id
union all
select * from table1 t1 right join table2 t2 on t1.id = t2.id
where t1.id is null;

select count(*) from table1 t1 left join table2 t2 on t1.id=t2.id
union all
select count(*) from table1 t1 right join table2 t2 on t1.id = t2.id
where t1.id is null;

#right join union all left exclusive join
select * from table1 t1 right join table2 t2 on t1.id=t2.id
union all
select * from table1 t1 left join table2 t2 on t1.id = t2.id
where t2.id is null;

select count(*) from table1 t1 right join table2 t2 on t1.id=t2.id
union all
select count(*) from table1 t1 left join table2 t2 on t1.id = t2.id
where t2.id is null;

#natural join
select * from table1 natural join table2;
select count(*) from table1 natural join table2;#will return inner join cause
#same column name

alter table table2 rename column id to eid;
select count(*) from table1 natural join table2; #will return cross join cause
#different column name

use dummy;

select * from customers;

select count(*) from customers cross join orders;

#cross join - 326
select count(*) from customers c inner join orders o on
c.customerNumber = o.customerNumber;

# left join - 350
select count(*) from customers c left join orders o on
c.customerNumber = o.customerNumber;

#left exclusive join - 24
select count(*) from customers c left join orders o on
c.customerNumber = o.customerNumber where o.customerNumber is null;

#right join - 326 
select count(*) from customers c right join orders o on
c.customerNumber = o.customerNumber;

#right exclusive join - 0
select count(*) from customers c right join orders o on
c.customerNumber = o.customerNumber where c.customerNumber is null;

#full join - 350
select count(*) from customers c left join orders o on
c.customerNumber = o.customerNumber
union all
select count(*) from customers c right join orders o on
c.customerNumber = o.customerNumber where c.customerNumber is null;

#natural join - 326
select count(*) from customers natural join orders;