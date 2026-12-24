#where clause - 
#where is a clause which is used to filter records/rows on the basis of
#specific column conditions.

#syntax - 
#select columnlist/* from tablename
#where search condition
#order by columnname {asc|desc};

#order of execution --
#from---> where---> select---> order by 

#column aliasing cannot be executed in where clause,
#due to order of execution , where executed before select
#command/clause,where column aliases are defined.

# where with comparision operator
# wasq to fetch customernumber,customername ,city ,state ,country, creditlimit from customers table 
#only fetch the detail of customer who belongs to usa

#[with equals to ]

SELECT 
    customernumber,
    customername,
    city,
    state,
    country,
    creditlimit
FROM
    customers
WHERE
    country = 'usa'
ORDER BY creditLimit ASC;

#[not equals to ]

SELECT 
    customernumber,
    customername,
    city,
    state,
    country,
    creditlimit
FROM
    customers
WHERE
    country != 'usa'
ORDER BY creditLimit ASC;

#wasq to fetch employeenumber , employeefullname , employeelastname ,jobtitel , opffice code ,from employees table\
# only fetch the employees who belongs to officecode 1?

select employeenumber ,concat( firstname ," ",lastname) ,jobtitle , officecode from employees
where officecode = 1;

# wasq to fetch ordernumber ,orderdate ,shippeddate and status  from orders 
#only fetch the order who place after 2003

select ordernumber, orderdate,shippeddate ,status from orders
where orderdate >= "2004-01-01";

#wasq to fetch employeenumber , firstname ,lastname , jobtitle,officecode , from employees and only fetch the employee whose jobtitle 
# sales representative?

select  employeenumber , firstname ,lastname , jobtitle,officecode from employees  
where jobTitle ="sales rep";

# wasq to fetch ordernumber ,productcode and ordervalues from orderdetails table and fetch the orders where ordervalues is greater than 2500
# and sort the data by ordervalues in desc order

select ordernumber ,productcode,quantityOrdered * priceEach as ordervalues from orderdetails
where quantityOrdered * priceEach >2500
order by ordervalues desc;

# wsq to fetch ,productcode ,productname  , productline , msrp, buyprice from products and fetch the products who belongs to 
#productline classic cars ,and sort the data by msrp in desc order

SELECT 
    productcode, productname, productline, msrp, buyprice
FROM
    products
WHERE
    productLine = 'classic cars'
ORDER BY MSRP DESC;


# wasq to fetch the customer payment details  who made payment before 2005  and sort it by paymentdate first in asc order and then 
# by amount in desc order

SELECT 
    *
FROM
    payments
WHERE
    paymentDate < '2005-01-01'
ORDER BY amount DESC;

#wasq to fetch customernumber,customername ,creditlimit from customer tables 
#only fetch the customer whose creditlimit is less than 
# or eqals to 100k?

SELECT 
    customernumber, customername, creditlimit
FROM
    customers
WHERE
    creditlimit <= '100000';
    
    
#wasq to fetch employeenumber,emp name,job title,office code from employees table 
#and only fetch the employees who belongs to officecode 1 AND have job title salesRepresentative"?

select employeenumber,concat(firstname," ",lastname) as empname ,jobtitle,officecode from employees
where officecode=1 and jobtitle="sales rep";

#wasq to fetch employeenumber,emp name,job title,office code from employees table 
#and only fetch the employees who belongs to officecode 1 OR have job title salesRepresentative"?

select employeenumber,concat(firstname," ",lastname) as empname ,jobtitle,officecode from employees
where officecode=1 or jobtitle="sales rep";

#wasq to fetch customernumber,customername,city,state,country from customers
#only fetch the customer who belongs to USA,FRANCE,JAPAN?

SELECT 
    customernumber, customername, city, state, country
FROM
    customers
WHERE
    country = 'usa' OR country = 'france'
        OR country = 'japan';

#wasq to fetch ordernumber,orderdate,status from orders table
#only fetch the only order fetched in 2004?

select ordernumber,orderdate,status from orders
where orderDate >="2004-01-01" and orderDate <="2004-12-31";

#wasq to fetch customernumber,customername,city,state,country,creditlimit from customers
# and only fetch the customers who belong to usa,australia,germany and have creditlimit
# greater than or equals to 50000?

select customernumber,customername,city,state,country,creditlimit from customers
where (country = "usa" or country = "australia" or country = "germany") 
and creditlimit >=50000; 

#wasq to fetch customernumber,checknumber,amount,paymentdate from payments table
#fetch the payment where amount paid between 3000 and 10000?

SELECT 
    customernumber, checknumber, amount, paymentdate
FROM
    payments
WHERE
    amount > 3000 AND amount < 10000;

#wasq to fetch customer details from customers table and 
#fetch the customer who belongs
#to country except USA and have creditlimit less than or equals to 50000 and greater than
# or equals to 100000?

SELECT 
    *
FROM
    customers
WHERE
    country != 'USA'
        AND creditLimit <= 50000
        or creditLimit >= 100000;

#wasq to fetch ordernumber,productcode,ordervalue from orderdetails table
#and fetch the ordervalue between 2000 and 3000?
SELECT 
    ordernumber,
    productcode,
    quantityordered * priceeach AS ordervalue
FROM
    orderdetails
WHERE
    quantityOrdered * priceEach > 2000
        AND quantityOrdered * priceEach < 3000;
        

#where clause between operator
#syntax
#columnname between low value and high value
#both low and high value are inclusive

#wasq to fetch employeenumber,empname,jobtitle,officecode from employees
#only fetch employee who belongs to officecode 2,3,4,5?

SELECT 
    employeenumber,
    CONCAT(firstname, ' ', lastname) AS empname,
    jobtitle,
    officecode
FROM
    employees
WHERE
    officecode BETWEEN 2 AND 5;

#wasq to fetch ordernumber,orderdate,shippeddate,status from orders table
#fetch the order placed between 2003 and 2004?

SELECT 
    ordernumber, orderdate, shippeddate, status
FROM
    orders
WHERE
    orderDate BETWEEN '2003-01-01' AND '2004-12-31';

#wasq to fetch ordernumber,productcode and their ordervalue from orderdetails table
#fetch the record whose ordervalue less than 2000 or greater than 3000?

SELECT 
    ordernumber,
    productcode,
    quantityordered * priceeach AS ordervalue
FROM
    orderdetails
WHERE
    quantityOrdered * priceEach NOT BETWEEN 2000 AND 3000;
    

#where clause -- operator --- IN / NOT IN

#wasq to fetch customernumber,customername,city,state,country from customers
#fetch records who belongs to USA,FRANCE,GERMANY,AUSTRALIA,JAPAN?

select customernumber,customername,city,state,country from customers
where country in ("USA","FRANCE","GERMANY","AUSTRALIA","JAPAN");

#wasq to fetch customernumber,customername,city,state,country from customers
#fetch records who does not belongs to USA,FRANCE,GERMANY,AUSTRALIA,JAPAN?

select customernumber,customername,city,state,country from customers
where country  not in ("USA","FRANCE","GERMANY","AUSTRALIA","JAPAN");

#wasq to fetch employees details from employees table and
#fetch the employee who belongs to officecode 2,4,5,7?

select * from employees
where officeCode in (2,4,5,7);

#wasq to fetch employees details from employees table and
#fetch the employee who does not belongs to officecode 2,4,5,7?

select * from employees
where officeCode not in (2,4,5,7);

#wasq to fetch productline,productcode,productname,msrp,buyprice from products table
#fetch the products whose productline either classic cars or vintage cars and have
#buy price greater than or equals to 30 and less than or equals to 60?

select productline,productcode,productname,msrp,buyprice from products
where productLine in ("classic cars","vintage cars")
and buyPrice between 30 and 60;

#WHERE CLAUSE OPERATOR (IS/IS NOT)
#wasq to fetch customernumber,customername,city,state,country from customers
#and only the customers whose state is null?
select customernumber,customername,city,state,country from customers
where state is null;

#wasq to fetch customernumber,customername,city,state,country from customers
#and only the customers whose state is not null?
select customernumber,customername,city,state,country from customers
where state is not null;

#wasq to fetch employees detail who does not report to anyone?
select * from employees 
where reportsTo is null;

#wasq to fetch employees detail who reports to anyone?
select * from employees 
where reportsTo is not null;

#wasq to fetch customername who does not manage by any sales rep?
select customername from customers
where salesRepEmployeeNumber is null;
select * from customers;
#like operator
#used for pattern matching
#%---> n no. of characters
# (_)---> underscore ---> equivalent to a single character.

#wasq to fetch customername from customers table
#fetch customer whose name starts with "a" ends with "."?
select customername from customers
where customerName like "a%.";
#wasq to fetch employeename from employees table
#whose lastname ends with "son"?
select concat(firstname," ",lastname) as employeename from employees
where lastName like "%son";

#wasq to fetch productname from products
#whose product name contains "car" keyword in it?
select productname from products
where productName like "%car%";

#wasq to fetch customername from customers
#whose name starts with vowels?
select customername from customers
where customerName like "a%" or customerName like "e%" or 
customerName like "i%"  or customerName like "o%" or customerName like "u%";

#wasq to fetch customername from customers
#where 2nd character is "i"?
select customername from customers
where customerName like "_i%";


#distinct
#syntax
#select distinct columname from tablename
#where search condition
#order by columname [asc|desc]alter
#order of execution
#from------> where -----> select ------> distinct -----> order by

#wasq to fetch country from customers table?
select country from customers;
select distinct country,state from customers;
select distinct country,state,city from customers;

#wasq to solve distinct status from order table
select distinct status from orders;



#wasq to fetch distinct productline from products table
select distinct productline from products;

#limit - row count
#select distinct columnlist from tablename
#where search condition
#order by columnname [asc| desc]
#limit rowcount offset [number];

#by default offset - 0 (means first record)
#order of execution
#from ----> where ----> select ------> distinct -----> order by ------> limit

#wasq to fetch customernumber,customername,creditilimit from customers and
#fetch top 5 records?

select customernumber,customername,creditlimit from customers
limit 5;

select customernumber,customername,creditlimit from customers
limit 5 offset 0;

#wasq to fetch top 5 highest creditlimit customer from customers table
#and fetch customernumber,customername and creditlimit?

select customernumber,customername,creditlimit from customers
order by creditLimit desc
limit 5 offset 0;

#wasq to fetch top 2nd highest creditlimit customer from customers table
#and fetch customernumber,customername and creditlimit?

select customernumber,customername,creditlimit from customers
order by creditLimit desc
limit 1 offset 1;

#wasq to fetch 2nd and 3rd least amount paid customers from
#payments table? fetch customernumber,paymentdate and amount?

select customernumber,paymentdate,amount from payments
order by amount asc
limit 2 offset 1;


#Find customers whose customerName starts with 'A' and
#creditLimit is greater than 50000.

select customername from customers
where customername like "A%" 
and creditLimit>50000;

#Retrieve customers whose country is USA and state is CA and
#creditLimit is greater than 70000.

select customername,country,state from customers
where country = "usa" and state = "CA"
and creditlimit > 70000;

#Find customers whose customerName contains Co and
#creditLimit is between 50000 and 120000.
select customername,creditLimit from customers
where customerName like "%Co.%"
and creditLimit between 50000 and 120000;

#Retrieve customers whose country is either USA or France?
select customername,country from customers
where country = "USA" or country = "FRANCE";

#Find customers whose creditLimit is not between 30000 and
#90000 and country is Germany.
select customername,country,creditLimit from customers
where creditLimit not between 30000 and 90000
and country = "Germany";

#Retrieve customers whose state is NULL and country is not
#USA
select customername,state from customers
where state is null
and country != "USA";

#Find customers whose customerName ends with Inc and
#creditLimit is greater than 60000.
select customername,creditLimit from customers
where customerName like "%inc"
and creditLimit > 60000;

#Retrieve customers whose city starts with S and country is
#USA and creditLimit is less than 100000.
select customername,city,creditLimit from customers
where city like "s%" and creditLimit < 100000;

#Find customers whose country is not in USA, Canada and
#creditLimit is greater than 50000.
select customername,country,creditLimit from customers
where country not in ("USA","canada") and creditLimit > 50000;

#Retrieve customers whose customerName contains 'Gift'
#and country is in USA, UK and creditLimit is greater than
#40000.
select * from customers
where country in ("usa","uk") 
and customerName like "%Gift%"
and creditLimit > 40000;

#Find customers whose country is USA and creditLimit is
#either greater than 100000 or less than 30000.
select customername,country,creditLimit from customers
where country = "USA"
and creditLimit not between 30000 and 100000;

#Retrieve customers whose customerName starts with 'A'
#and ends with 'Co' and creditLimit is greater than 50000.
select customername,creditlimit from customers
where customerName like "A%Co"
and creditLimit > 50000;

#Find customers whose city has 'A' as the second character
#and creditLimit is greater than 40000.
select customername,city,creditlimit from customers
where city like "_a%"
and creditLimit > 40000;


#Retrieve customers whose creditLimit is between 20000
#and 1000000 and country is not USA and state is not NULL.
select customername,city,creditlimit from customers
where country !="USA"
and state is not null
and creditLimit between 20000 and 100000;

#Find customers whose customerName contains Store or
#creditLimit is between 70000 and 90000.
select customername,creditlimit from customers
where customerName like "%store%"
or creditLimit between 70000 and 90000;

#Retrieve customers whose country is USA and state is
#either CA or NY and creditLimit is greater than 100000 or less
#than 30000.
select customername,country,state,creditlimit from customers
where country = "usa"
and state in ("CA","NY")
and creditLimit not between 30000 and 100000;

#Find customers whose customerName contains Gift and
#country is in USA, France, Germany and creditLimit is not
#between 50000 and 120000.
select customername,country,creditlimit from customers
where customerName like "%gift%"
and country in ("usa","france","germany")
and creditLimit not between 50000 and 120000;

#Retrieve customers whose state is NULL and country is
#not in France, Germany and creditLimit is greater than
#60000.
select customername,country,state,creditLimit from customers
where state is null
and country not in ("france","germany")
and creditLimit > 60000;

#Find customers whose country is USA and state is CA or
#country is France and creditLimit is greater than 100000.
select customername,country,state,creditLimit from customers
where country = "usa"
and state = "ca"
or country = "France"
and creditLimit > 100000;

#Retrieve customers whose creditLimit is greater than
#50000 and customerName contains o and country is either
#USA or UK and state is not NULL and creditLimit is not
#between 60000 and 80000.
select customername,country,state,creditLimit from customers
where creditLimit > 50000
and customerName like "%o%"
and country in ("usa","uk")
and state is not null
and creditLimit not between 60000 and 80000;

#Wasq to fetch 2nd and 3rd highest ordervalue order from
#orderdetails table?
select quantityordered,priceeach,quantityordered*priceeach as ordervalue from orderdetails
order by ordervalue desc
limit 2 offset 1;

#Wasq to fetch least msrp product from products table?
select productName,msrp from products
order by msrp asc
limit 1 offset 0;