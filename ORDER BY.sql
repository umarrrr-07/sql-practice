#order by is a clause which is used to arrange / sort
#records (rows) either in ascending  order or descending order.
#by default order by clause sort data in ascending order.
#syntax:
#select columnlist/* from tablename
#order by columnname {asc/desc};

#order of execution:
#from ----->> select ----->> order by
#column aliasing will work in order by clause.
#due to order of execution,order by executed
#after select command.

#wasq to fetch customernumber,customername,city,state,country,credilimit
#from customers and sort the records by creditlimit in desc order.

select customernumber,customername,city,state,country,creditlimit from customers
order by creditLimit desc;

#wasq to fetch employeenumber,empfullname,jobtitle,officecode
#from employees table? and sort the records by firstname in asc order?

select employeenumber,concat(firstname," ",lastname) as empfullname,jobtitle,officecode
from employees
order by firstname asc;

#wasq to fetch ordernumber,orderdate,shippeddate,status from orders and sort
#the record by order placed most recent one to least recent one?

select ordernumber,orderdate,shippeddate,status from orders
order by orderdate desc;

#order by with null values
#wasq to fetch customernumber,customername,city,state,country
#from customers and sort the data by state in asc order?

select customernumber,customername,city,state,country
from customers
order by state asc;

#order by clause with column aliasing
#wasq  to fetch ordernumber,productcode and ordervalue
#from orderdetails table and sort the data by ordervalue in desc order?
select ordernumber,productcode,quantityordered*priceeach as ordervalue 
from orderdetails
order by ordervalue desc;

#multiple column sorting
#wasq to fetch customernumber,customername,city,state,country, creditlimit
#from customers table and sort the data by country in alphabetical order first
#then by creditlimit in desc order?

select customernumber,customername,city,state,country,creditlimit
from customers
order by country asc,creditLimit desc;

#wasq to fetch employeenumber,employeename,officecode,jobtitle from employees
#and sort the data by officecode first in asc order
#and then by jobtitle in asc order?

SELECT 
    employeenumber,
    CONCAT(firstname, ' ', lastname) AS employeename,
    officecode,
    jobtitle
FROM
    employees
ORDER BY officecode ASC , jobtitle ASC;


#wasq to fetch customernumber,contactlastname,contactfirstname from customers table
#and sort the data by contactlastname and contactfirstname both in alphabetical order?

SELECT 
    customernumber, contactlastname, contactfirstname
FROM
    customers
ORDER BY contactLastName ASC , contactFirstName ASC;


#wasq to fetch productcode,productname,productline,msrp,buyprice from productstable
#and sort the data by productline in asc order and then by buyprice in desc order?

SELECT 
    productcode, productname, productline, msrp, buyprice
FROM
    products
ORDER BY productline ASC , buyPrice DESC;

#