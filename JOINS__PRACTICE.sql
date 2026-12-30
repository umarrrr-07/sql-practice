#1.wasq to fetch customernumber, creditlimit , ordernumber ,orderdate 
#from customers?
#(fetch record either who have placed order or not ).
select customernumber,creditlimit,ordernumber,orderdate from customers
left join
orders using (customernumber);

#2.wasq to fetch customername and their ordervalue 
#(fetch records of a customer who have placed
#any order)?
select customername,quantityordered*priceeach as ordervalue from customers
inner join
orders using (customernumber)
inner join
orderdetails using (ordernumber);

#3.Wasq to fetch customernumber , customername, city,state,country,paymentdate
#and amount? (customer who made payment)
select customernumber,customername,city,state,country,paymentdate,amount
from customers
inner join
payments using (customernumber);


#4.wasq to fetch employeenumber, employeename and their ordervalue 
#(only fetch common records between tables )?
select employeenumber,concat(firstname," ",lastname) as employeename,
quantityordered*priceeach 
as ordervalue
from employees e
inner join
customers c on e.employeeNumber=c.salesRepEmployeeNumber 
inner join
orders using (customernumber)
inner join
orderdetails using (ordernumber);

#5.wasq to fetch productline ,productname ,orderdate and ordervalue?
#(fetch the records of a product that have been sold)?
select productline,productname,orderdate,quantityordered*priceeach as ordervalue
from products
inner join
orderdetails using (productcode)
inner join
orders using (ordernumber);

#6. wasq to fetch customers who have sales representative but never placed any order?
#(fetch employeename, customername only)
select customername,concat(firstname," ",lastname) as employeename from customers c
inner join
employees e on c.salesRepEmployeeNumber = e.employeeNumber




#7.wasq to fetch employeename and ordervalue ? 
#(only fetch the employee who managed any customer)
select concat(firstname," ",lastname) as employeename , quantityordered*priceeach
as ordervalue from employees e
inner join
customers c on e.employeeNumber=c.salesRepEmployeeNumber
inner join
orders using (customernumber)
inner join
orderdetails using (ordernumber);

#8. wasq to fetch customer who have placed any order but not made any payment yet?
# (customer,orders,payments table)
select customername from customers
inner join
orders using (customernumber)
left join
payments using (customernumber)
where
amount is null;