#1.	Fetch customerName and country from customers table sorted by 
# customerName in ascending order. 
use dummy;
select customername,country from customers order by customerName asc;

#2.Retrieve firstName and lastName from employees 
# sorted by lastName in descending order. 
select FirstName,LastName from employees
order by lastname desc;

#3.Display productName and productLine from products 
# sorted by productLine in ascending order. 
select productname,productline from products order by productLine asc;

#4. Get city and phone from offices sorted by city alphabetically.
select city,phone from offices order by city asc;

#5.Fetch orderNumber and orderDate 
# from orders sorted by orderDate in descending order. 
select ordernumber,orderdate from orders order by orderdate desc;

#6.Retrieve productCode and quantityInStock 
# from products sorted by quantityInStock in ascending order.
select productcode,quantityinstock from products order by quantityinstock asc;

#7.Fetch customerName, creditLimit 
# from customers sorted by creditLimit in descending order. 
select customerName,creditlimit from customers order by creditlimit desc;

#8.Display firstName, jobTitle 
# from employees sorted by jobTitle in ascending order.
select firstname,jobtitle from employees order by jobtitle asc;

#9.	Retrieve orderNumber, status from orders
# sorted by status in descending order. 
select ordernumber,status from orders order by status desc;

#10.Fetch productName, buyPrice from products 
#sorted by productline in asc.
select productname,buyprice from products order by productline asc;

#11.Get customerName, state from customers 
#sorted by state in ascending order.
select customername,state from customers order by state asc;

#13.Display city, country from offices 
#sorted first by country asc.
select city,country from offices order by country asc;

#14.Fetch customerName, state from customers 
#where state may contain NULL values, 
#and sort such that NULL values appear last.
select customername,state from customers order by state desc;

#15.Retrieve customerName, creditLimit from customers
#sorted by creditLimit, placing NULL values first.
select customername,creditlimit from customers order by creditlimit asc;

#16.Fetch firstName, lastName 
#create an alias full_name (concatenate first and last name). 
# Sort the result by officecode in asc.
select firstname,lastname,concat(firstname," ",lastname) as full_name
from employees 
order by officecode asc;

#17.Wasq to fetch customernumber,contactfullname,city,state,country from customers
#and sort the record by contactfullname in alphabetical order?
select customernumber,concat(contactfirstname," ",contactlastname)
as contactFullname 
from customers 
order by contactfullname asc;

#18.Wasq to fetch customer payment details
#and sort the data by payment made most recent to least recent?
select * from payments order by paymentDate desc;