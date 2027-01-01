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

#wasq to fetch total ordervalue of each productline?
select productLine,sum(quantityordered*priceeach) as total_order_value from products
inner join
orderdetails using (productcode)
group by productLine;

#wasq to fetch customer and their ordercount? (use inner join)
select customername,count(ordernumber) from customers
inner join
orders using (customernumber)
group by customerNumber;

#wasq to fetch employeename and their customercount? (use inner join)
select concat(firstname," ",lastname) as employeename , count(customernumber) from customers c
inner join
employees e on c.salesRepEmployeeNumber=e.employeeNumber
group by concat(firstname," ",lastname);



#multiple aggregated with single non aggregated column

#wasq to fetch total quantity ordered and total ordervalue of each product line?
select productline,sum(quantityordered*priceeach) as tov , sum(quantityordered) as tqo
from products inner join orderdetails using (productcode)
group by (productline);

#wasq to fetch ordercount and total ordervalue of each customer?
select customername,count(distinct ordernumber) as ordercount,
sum(quantityordered*priceeach) as tov from customers inner join
orders using (customernumber) inner join orderdetails using (ordernumber)
group by customername;


#wasq to fetch total order value of each productline of each orderyear?
select productline , year(orderdate) as orderyear,sum(quantityordered*priceeach) as tov
from products inner join orderdetails using (productcode)
inner join orders using (ordernumber)
group by productLine , orderyear;

#wasq to fetch totalquantityordered,totalordervalue of each customer of each
#orderyear?

select customername,sum(quantityordered) as toq , sum(quantityordered*priceeach) as tov,
year(orderdate) as order_year from customers inner join orders using (customernumber)
inner join orderdetails using (ordernumber)
group by customerName,order_year;

#wasq to fetch avg amount paid by customers in each payment year?
select avg(amount) as avg_amount , customername, year(paymentdate) as payment_year
from payments inner join customers using (customernumber)
group by customerName,payment_year;

#wasq to fetch customercount , total ordervalue of each employeename?
#(only fetch the employee who have managed any customer)
select concat(firstname," ",lastname) as empfullname