use db_joins;
#cross join
select * from table1 cross join table2;
#count
select count(*) from table1 cross join table2;

#inner join
select count(*) from table1 t1 inner join table2 t2 ON t1.id=t2.id;
#left join
select count(*) from table1 t1 left join table2 t2 on t1.id = t2.id;
#left exclusive
select count(*) from table1 t1 left join table2 t2 on t1.id = t2.id where t2.id is null;

#Fetch orderNumber, productName, quantityOrdered and priceEach for all items 
#where quantityOrdered is between 30 and 50 and 
#priceEach is greater than 100.
select ordernumber,productname,quantityordered,priceeach from orderdetails
inner join
products using (productcode)
inner join
orders using (ordernumber)
where 
quantityOrdered between 30 and 50
and
priceEach > 100;

#Fetch customerName and orderNumber of all customers 
#whose creditLimit is greater than 100000, 
#including customers who never placed an order.
select customername,ordernumber from customers
left join
orders using (customernumber)
where
creditLimit > 100000;

#Fetch employee full name, customerName and payment amount for every customer 
#managed by an employee, including customers who have made no payment. 
#Only include customers whose creditLimit is between 50000 and 100000.
select concat(firstname," ",lastname) as emp_full_name,customername,amount
from employees e
left join
customers c on e.employeeNumber=c.salesRepEmployeeNumber
left join
payments using (customernumber)
where
creditLimit between 50000 and 100000;


#Fetch productName, MSRP and orderNumber of all products whose MSRP is between 100 and 150 
#and buyPrice is less than 80, including products that were never ordered.
select productname,msrp,ordernumber from products
left join
orderdetails using (productcode)
where
MSRP between 100 and 150
and
buyPrice < 80;
select * from offices;
#Fetch office city, employee full name and customerName
#for employees 
#working in offices of 'USA' or 'France', 
#whose employeeNumber is greater than 1100 and less than 1500. 
#Employees who manage no customers must also appear.
select o.city,concat(firstname," ",lastname) as emp_full_name , customername
from offices o
inner join
employees e using (officecode)
left join
customers c on e.employeeNumber=c.salesRepEmployeeNumber
where
o.country in ("usa","france")
and
employeeNumber between 1100 and 1500;

#Fetch customerName, orderNumber, productCode and quantityOrdered for customers 
#whose country is 'Germany', 'Spain' or 'Portugal' 
#and whose creditLimit is less than 80000. 
#Customers who never placed an order must also appear.
select customername,ordernumber,productcode,quantityordered from customers c
left join
orders o using (customernumber)
inner join
orderdetails od using (ordernumber)
inner join
products using (productcode)
where
c.country in ("germany","spain","portugal")
and
c.creditLimit < 80000;