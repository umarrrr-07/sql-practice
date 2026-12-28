#wasq to fetch customernumber , customername and the amount paid
#only fetch the records where amount is greater than 5000
#sort the records by payment date from most recent to least recent?
select c.customernumber , customername , amount from customers c 
inner join
payments p on c.customerNumber = p.customerNumber
where amount > 5000
order by paymentDate desc;

#wasq to fetch customername who have placed any order?
select distinct customername from customers c inner join orders o 
on c.customerNumber = o.customerNumber;

#wasq to fetch customername,ordernumber
#only fetch customer's either who have placed any order or not?
select customername,ordernumber from customers c 
left join
orders o on c.customerNumber=o.customerNumber order by ordernumber asc;

#wasq to fetch customername who have not paid any order?
select customername from customers c 
left join
orders o on c.customerNumber=o.customerNumber
where o.customerNumber is null;

#wasq to fetch ordernumber,orderdate,ordervalue
#only fetch the orders whose ordervalue is greater than
#or equals to 2000 and less than or equals to 3000?

select o.ordernumber,orderdate,quantityordered*priceeach as ordervalue
from orders o inner join orderdetails od
on o.orderNumber = od.orderNumber
where
quantityOrdered*priceEach between 2000 and 3000;

#wasq to fetch productname that have never been sold?
select productname from products p left join orderdetails od
on p.productCode = od.productCode
where od.productCode is null;

#wasq to fetch employeename and the name of customers they managed?
select concat(firstname," ",lastname) as employeename from employees e
inner join
customers c 
on e.employeeNumber = c.salesRepEmployeeNumber;

#wasq to fetch employeename who does not managed any customers?
select concat(firstname," ",lastname) as employeename from employees e
left join
customers c
on e.employeeNumber = c.salesRepEmployeeNumber
where c.salesRepEmployeeNumber is null;

#wasq to fetch customernumber,customername,ordernumber,orderdate,ordervalue
# and product name?(only fetch the records whose order value is greater than 2000?
select customernumber,customername,ordernumber,orderdate,
quantityordered*priceeach as ordervalue,productname from customers
inner join
orders using (customernumber)
inner join
orderdetails using (ordernumber)
inner join
products using (productcode)
where
quantityOrdered*priceEach > 2000;

#wasq to fetch customername and their ordervalue
#fetch the customers either who have placed any order or not?
select customername,quantityordered*priceeach as ordervalue
from customers
left join
orders using (customernumber)
left join
orderdetails using (ordernumber);

#wasq to fetch employeename and their respective sales representative name
#(only fetch the customers who have sales rep but not placed any order)?
select concat(firstname," ",lastname) as sales_rep_name , customerName
from employees e
inner join
customers c on e.employeeNumber=c.salesRepEmployeeNumber
left join
orders o using (customernumber)
where
o.customerNumber is null;

#wasq to fetch customername who have placed an order but not made any payment yet?
select customerName from customers c
inner join 
orders o using(customernumber)
left join
payments p using (customernumber)
where p.customerNumber is null;

#wasq to fetch employeename and ordervalue?
#only fetch the employee who have managed any customer
select concat(firstname," ",lastname) as employeename,quantityordered*priceeach
as ordervalue from employees e inner join customers c on 
e.employeeNumber=c.salesRepEmployeeNumber inner join orders o using (customernumber)
inner join orderdetails using (ordernumber);