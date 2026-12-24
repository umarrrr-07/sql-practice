-- 1. Display the customer number, customer name, and credit limit from the customers table.
# Sort the records by credit limit from highest to lowest.
SELECT 
    customernumber, customername, creditlimit
FROM
    customers
ORDER BY creditLimit DESC;

-- 2. Display the product code, product name, and buy price from the 
#products table.
# Sort the products by buy price from lowest to highest.
SELECT 
    productcode, productname, buyprice
FROM
    products
ORDER BY buyPrice ASC;

-- 3. Display the order number, order date, and status from the orders table. 
#Sort the orders from the oldest order date to the newest.
SELECT 
    ordernumber, orderdate, status
FROM
    orders
ORDER BY orderDate ASC;

-- 4. Display the employee number, first name, last name, and job title 
#from the employees table. 
#Sort the employees alphabetically by last name.
SELECT 
    employeenumber, firstname, lastname, jobtitle
FROM
    employees
ORDER BY lastname ASC;

-- 5. Display the check number, payment date, and amount from the payments table. Sort the payments from
-- the highest amount to the lowest amount.
SELECT 
    checknumber, paymentdate, amount
FROM
    payments
ORDER BY amount DESC;

-- 6. Display the customer number, country, city, and customer name from the customers table. Sort the
-- result first by country in ascending order and then by city in ascending order.
SELECT 
    customernumber, country, city, state, customername
FROM
    customers
ORDER BY country ASC , city ASC;

-- 7. Display the product code, product name, product line, and buy price from the products table. Sort the
-- result by product line alphabetically and, within each product line, show the most expensive products
-- first based on buy price.
SELECT 
    productcode, productname, productline, buyprice
FROM
    products
ORDER BY productLine ASC , buyPrice DESC;

-- 8. Display the order number, order date, status, and customer number from the orders table. Sort the
-- result first by status alphabetically and then by order date from newest to oldest.
SELECT 
    ordernumber, orderdate, status, customernumber
FROM
    orders
ORDER BY status ASC , orderdate DESC;

-- 9. Display the order number, product code, quantity ordered, and price each from the orderdetails table.
-- Sort the result first by order number in ascending order and then by quantity ordered from highest to
-- lowest.
SELECT 
    ordernumber, productcode, quantityordered, priceeach
FROM
    orderdetails
ORDER BY orderNumber ASC , quantityOrdered DESC;

-- 10. Display the employee number, last name, first name, and job title from the employees table. Sort the
-- result first by job title alphabetically, then by last name, and finally by first name.
SELECT 
    employeenumber, lastname, firstname, jobtitle
FROM
    employees
ORDER BY jobTitle ASC , lastname ASC , firstname ASC;

-- 11. Display customer name and credit limit from the customers table. Give the credit limit the alias
-- `Maximum Credit` and sort the result using this alias from highest to lowest.
SELECT 
    customername, creditlimit AS maximum_credit
FROM
    customers
ORDER BY maximum_credit DESC;

-- 12. Display product name, buy price, and MSRP from the products table. Give buy price the alias `Purchase
-- Price` and sort the result using the alias from lowest to highest.
SELECT 
    productname, buyprice AS purchase_price, msrp
FROM
    products
ORDER BY purchase_price ASC;

-- 13. Display order number, product code, quantity ordered, and price each from the orderdetails table.
-- Give quantity ordered the alias `Ordered Quantity` and price each the alias `Unit Price`. Sort first by
-- `Ordered Quantity` from highest to lowest and then by `Unit Price` from lowest to highest.
SELECT 
    ordernumber,
    productcode,
    quantityordered AS Ordered_Quantity,
    priceeach AS Unit_Price
FROM
    orderdetails
ORDER BY Ordered_Quantity DESC , Unit_Price ASC;

-- 14. Display customer name, country, and credit limit from the customers table. Use the aliases `Customer`,
-- `Country`, and `Credit` respectively. Sort first by `Country` alphabetically and then by `Credit` from highest
-- to lowest.
SELECT 
    customername AS customer, country, creditlimit AS credit
FROM
    customers
ORDER BY country ASC , credit DESC;

-- 15. Display customer number, customer name, and sales representative employee number from the
-- customers table. Sort the result by sales representative employee number in ascending order and observe
-- how NULL values are positioned.
SELECT 
    customernumber, customername, salesrepemployeenumber
FROM
    customers
ORDER BY salesRepEmployeeNumber ASC;

-- 16. Display customer number, customer name, and sales representative employee number from the
-- customers table. Sort the result by sales representative employee number in descending order and
-- observe how NULL values are positioned.
SELECT 
    customernumber, customername, salesrepemployeenumber
FROM
    customers
ORDER BY salesRepEmployeeNumber DESC;

-- 17. Display order number, order date, shipped date, and status from the orders table. Sort the result by
-- shipped date in ascending order and observe where the NULL shipped dates appear.
SELECT 
    ordernumber, orderdate, shippeddate, status
FROM
    orders
ORDER BY shippedDate ASC;

-- 18. Display order number, status, and comments from the orders table. Sort the result by comments in
-- ascending order and observe the position of NULL values.
SELECT 
    ordernumber, status, comments
FROM
    orders
ORDER BY comments ASC;

-- 19. Display country, city, credit limit, and customer name from the customers table. Sort the result first by
-- country in ascending order, then by city in descending order, then by credit limit in descending order, and
-- finally by customer name in ascending order.
SELECT 
    country, city, creditlimit, customername
FROM
    customers
ORDER BY country ASC , city DESC , creditLimit DESC , customerName ASC;

-- 20. Display product name, product line, quantity in stock, buy price, and MSRP from the products table.
-- Use the aliases `Stock`, `Cost`, and `Retail Price` for the last three columns respectively. Sort first by
-- product line ascending, then Stock descending, then Cost ascending, and finally Retail Price descending.
SELECT 
    productname,
    productline,
    quantityinstock AS stock,
    buyprice AS cost,
    msrp AS retail_price
FROM
    products
ORDER BY productLine ASC , stock DESC , cost ASC , retail_price DESC;

-- 21. Display order number, order date, and shipped date from the orders table. Write a query using only
-- SELECT and ORDER BY that places orders with NULL shipped dates first, followed by shipped dates from
-- oldest to newest.
SELECT 
    ordernumber, orderdate, shippeddate
FROM
    orders
ORDER BY shippedDate ASC , shippedDate ASC;

-- 22. Display customer number, customer name, and sales representative employee number from the
-- customers table. Write a query using only SELECT and ORDER BY that places customers with NULL sales
-- representative employee numbers first, followed by the remaining customers in ascending employee-
-- number order.
SELECT 
    customernumber, customername, salesrepemployeenumber
FROM
    customers
ORDER BY salesRepEmployeeNumber ASC , customerNumber ASC;

-- 23. Display product name, buy price, and MSRP from the products table. Give buy price the alias `Cost` and
-- MSRP the alias `MRP`. Sort the result first by `MRP` from highest to lowest and then by `Cost` from lowest
-- to highest.
SELECT 
    productname, buyprice AS cost, msrp AS MRP
FROM
    products
ORDER BY mrp DESC , cost ASC;