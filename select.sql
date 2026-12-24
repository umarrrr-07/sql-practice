select 10*10;

select 1+3;

select now();

select concat("decode" , " " , "data" , " ", "academy") as fullname;
select concat("decode" , " " , "data" , " ", "academy") fullname;

#select... from
# syntax
#select */columnlist/expression/function from tablename;


#order of execution
#from ---- > select

#wasq to fetch customer's detail from customers table?

use dummy;
select * from customers;

#wasq to fetch productcode,productname,productline,msrp,buyprice
#from productstable?

select productcode,productname,productline,msrp,buyprice
from products;

#wasq to fetch ordernumber,productcode and ordervalue from orderdetails table?

select ordernumber,productcode,quantityordered * priceeach as ordervalue
from orderdetails;

#wasq to fetch employeenumber,empfullname,jobtitle,officecode from
#employees table?

select employeenumber,concat(firstname," ",lastname) as empfullname,
jobtitle,officecode from employees;

#wasq to fetch customernumber,contactfullname,city,state,country,
#creditlimit from customers table?

select customernumber,concat(contactfirstname," ",contactlastname) as contactfullname,city,state,country,creditlimit
from customers;

#wasq to fetch ordernumber,orderdate,shippeddate,status from orders table?
select ordernumber,orderdate,shippeddate,status from orders;

#wasq to fetch customers payment details from payments table?
select * from payments;

#wasq to fetch ordernumber,ordervalue and orderLinenumber 
#from orderdetails table?
select ordernumber,quantityordered*priceeach as ordervalue,orderLinenumber
from orderdetails;