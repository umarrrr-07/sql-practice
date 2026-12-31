# Group by

#Aggregate function - 
#performs calculation on a set of rows / data values
#and return a summarized row (Single output).

#Group By
#Group by is a clause that group/combines rows that have identical/same
#values in a specific column into a summarized row. 
#IT is mostly used with aggregate functions like SUM,MAX,MIN,AVG,COUNT.

#Syntax -
#select columnlist from tablename
#where search condition
#group by columname
#order by columnname {asc|desc}
#limit;

#order of execution
#from -----> where -----> group by -----> 
#select -----> distinct ----> order by
#----> limit

#exception in mysql -> column alias used in group by clause in MYSQL RDBMS.

#basic group by
select status from orders;

select distinct status from orders;

select status from orders group by status;

#group by with aggregate function

#wasq to fetch status and their statuscount from orders table?

select status,count(status) as status_count from orders
group by status;

#wasq to fetch country and their customercount from customers table?
select country,count(customernumber) as customer_count from customers
group by country;

#wasq to fetch productcount of each productline?
select productline,count(productcode)as productcount from products
group by productline;

#wasq to fetch totalordervalue of each productline?

#wasq to fetch customer and their ordercount? (use inner join)

#wasq to fetch employeename and their customercount? (use inner join)