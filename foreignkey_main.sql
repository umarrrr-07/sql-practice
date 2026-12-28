create database db_croma;

use db_croma;

create table products(pid int primary key,pname varchar(100),
price decimal(10,2));

create table users(uid int primary key,uname varchar(100),
city varchar(100));

# create table tablename(col1name datatype,col2name datatype,
# .....colNname datatype,foreign key (col2name) references
# parentablename(primary key columnname));

create table orders(oid int primary key,pid int,
userid int, foreign key (userid) references users(uid));

desc orders;

# add foreign key to an existing table
# alter table tablename add foreign key (columnname)
# references parentablename(primary key colname);

alter table orders add foreign key (pid) references
products(pid);

desc orders;

# remove foreign key from an existing table

# alter table tablename drop foreign key fkdefaultname;
# alter table tablename drop key non-uniquedefaultname;

alter table orders drop foreign key orders_ibfk_1;
alter table orders drop key userid;

desc orders;

alter table orders drop foreign key orders_ibfk_2;
alter table orders drop key pid;

desc orders;

alter table orders add foreign key (userid) references  users(uid);

desc orders;

# insert into parent table(users)

insert into users(uid,uname,city) values
(1,"A","X"),(2,"B","Y"),(3,"C","X"),(4,"D","X"),
(5,"E","Y"),(6,"F","X");

select * from users;

# insert into child table - orders

insert into orders(oid,pid,userid) values
(101,201,1);

select * from orders;

insert into orders(oid,pid,userid) values
(102,201,20);
# error - because userid - 20 does not exist in parent table

insert into orders(oid,pid,userid) values
(102,201,2),(103,202,1),(104,203,3),(105,203,4),(106,203,2),
(107,201,1),(108,202,4);

select * from orders;

# delete from parent table (users)

delete from users where uid=6;

select * from users;

delete from users where uid=1;
# error - uid 1 also exist in child table

alter table orders drop foreign key orders_ibfk_1;
alter table orders drop key userid;

alter table orders add foreign key (userid) references users(uid)
on delete set null;

delete from users where uid=1;

select * from users;
select * from orders;

# delete from child table
delete from orders where oid=104;

select * from orders;

# UPDATE IN PARENT TABLE:(users)

update users set uid=50 where uid=5;

select * from users;

update users set uid=20 where uid=2;
# error - uid 2 also exist in child table

alter table orders drop foreign key orders_ibfk_1;
alter table orders drop key userid;

alter table orders add foreign key (userid) references users(uid)
on update cascade on delete cascade;

update users set uid=20 where uid=2;

select * from users;
select * from orders;

# update in child table
update orders set userid=40 where oid=105;
# error 

# delete from parent table (on delete cascade )

delete from users where uid =4;

select * from users;
select * from orders;




drop database db_croma;

create database db_croma;
use db_croma;

create table products(pid int primary key,pname varchar(100),
price decimal(10,2));

create table users(uid int primary key,uname varchar(100),city 
varchar(100));

create table orders(oid int primary key,pid int ,userid int,
foreign key (userid) references users(uid) on delete set null on update 
cascade,
foreign key (pid) references products(pid) on delete cascade on 
update cascade);



















