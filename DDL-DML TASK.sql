create database croma_db;
use croma_db;
create table products(pro_id int,pro_name varchar(50),
pro_category char(50),buyprice decimal(10,2),quantity int);
desc products;
rename table products to pro;

alter table pro add column expiry_date date;
desc pro;
alter table pro drop column expiry_date;
alter table pro rename column pro_id to p_id;
alter table pro modify pro_category varchar(50);
insert into pro(p_id,pro_name,pro_category,buyprice,quantity,
expiry_date)
values (101,'lotion','cosmetic',99,1,'2025-01-01');
select * from pro;
insert into pro(p_id,pro_name,pro_category,buyprice,quantity,
expiry_date)
values
(102,'creame','cosmetic',122,2,'2027-01-01'),
(103,'vaseline','cosmetic',133,4,'2023-01-01'),
(104,'sunscreen','cosmetic',300,7,'2028-01-22');
select * from pro;
insert into pro set p_id=105,pro_name="lipstick",
pro_category='cosmetic',buyprice=99,quantity=2,expiry_date=
'2027-02-22';
select * from pro;