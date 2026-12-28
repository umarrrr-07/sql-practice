create database office_db100;

use office_db100;

create table employees(empid int,empname varchar(100),
salary decimal(10,2),doj date,city varchar(100),mobile varchar(20));

desc employees;

# rename table
# rename table tableoldname to tablenewname;

rename table employees to emp;

desc emp;

# alter 
# alter table tablename add column colname datatype;

alter table emp add column gender varchar(10);

desc emp;

# remove column 
# alter table tablename drop column columnname;

alter table emp drop column mobile;

# rename column 
# alter table tablename rename column cololdname to colnewname;

alter table emp rename column empid to eid;

desc emp;

# change datatype
# alter table tablename modify columnname newdatatype;

alter table emp modify eid tinyint;

alter table emp modify empname varchar(50);

alter table emp modify salary decimal(8,2);

desc emp;


# DML - data manipulation language
# works on records/rows/datavalue. 
# insert 
# standard insertion
# single record insertion

# insert into tablename(col1name,col2name...colNname)
# values (dv1,dv2...dvN);

insert into emp(eid,empname,salary,doj,city,gender)
values
(101,'abc',98000,'2022-01-01','bhopal','male');

select * from emp;

# mutliple - record

insert into emp(eid,empname,salary,doj,city,gender)
values
(102,"def",97000,"2022-07-14","indore","female"),
(103,"xyz",96000,"2022-06-23","bhopal","female"),
(104,"hij",92000,"2022-01-10","gwalior","male");

select * from emp;

# extension based insertion
# insert into tablename set col1name=dv1,col2name=dv2...
# colnname=dvN;


insert into emp set eid=105,empname="pqr",salary=98000,
doj='2023-01-07',city="indore",gender="male";

select * from emp;

# update
# update tablename set columname= newdatavalue
# where columnname=dv;

update emp set empname="akash"
where eid=101;

# error code - 1175

set sql_safe_updates=0;

select * from emp;

update emp set empname="amit",doj="2022-07-13",city="jabalpur"
where eid=102;

select * from emp;

update emp set salary = 95000;

select * from emp;

# delete 
# delete from tablename where columnname=dv;

delete from emp where eid=101;

select * from emp;

start transaction;

delete from emp where eid=102;

select * from emp;

rollback;

select * from emp;

start transaction;

delete from emp;

select * from emp;

rollback;

# trunacte
# delete data  permanently but structure exists.

truncate table emp;

select * from emp;

# drop table 
# drop table tablename;

drop table emp;

# drop database
# drop database databasename;
drop database office_db100;

