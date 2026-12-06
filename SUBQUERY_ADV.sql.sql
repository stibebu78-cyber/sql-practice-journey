
/*ADVANCED SQL- SUBQUERIES
1) RESULT TYPE - 
    A) SCALAR SUBQUERY
    B) ROW SUBQUERY 
    C) TABLE SUBQUERY 

*/

-- A) SCALAR SUBQUERY

SELECT 
  AVG(sales) 
FROM dbo.orders

-- B) ROW SUBQUERY 
SELECT 
  customerid
FROM dbo.orders

-- C) TABLE SUBQUERY

SELECT
customerid,
sales
FROM dbo.orders

/*2) SUBQUERY - BY LOCATION
       A) SELECT 
       B) FROM
       C) JOIN
       D) WHERE

*/

/*A) subquery INSIDE FROM clause
EX1- Find the products that have a price higher than the average price of all products

*/
SELECT * 

FROM (

    SELECT 
        productid,
        price,
        AVG(price) OVER() AVG_price
    FROM dbo.products)t
WHERE price > AVG_price

-- Ex2- Rank customers based on their total amount of sales


    SELECT *, 

        RANK () OVER (ORDER BY Total_Sales DESC) Total_AmRANK

    FROM (

        SELECT
            customerid,
            SUM(sales) As Total_Sales
        FROM dbo.orders 
        GROUP BY customerid
    
        )t


/*2) subquery inside SELECT clause
 Ex1- show the product IDs, names, price, and total number of orders
*/

SELECT 
    productid,
    product,
    price,
    (SELECT
         COUNT(productid) 
     FROM dbo.orders)As Total_Orders
 FROM dbo.products

 /*3) subquery in JOIN clause
     EX- Show all customer details and find total order for each customer
 */

 SELECT 
 c.*,
 o.Total_orders
 
 FROM dbo.customers c
 LEFT JOIN (
 
     SELECT 
         customerid,
         COUNT(*) Total_orders
     FROM dbo.orders
     GROUP BY customerid) o
ON c.customerid = o.customerid

/*4) SUBQUERY IN WHERE CLAUSE
   A) Comparison operators - =, <, >, <=, >=, !=
    Find the products that have a price higher than the average price of all products
*/

SELECT 
    productid,
    price,
    (SELECT AVG(price) FROM dbo.products) Avg_price
FROM dbo.products
WHERE price > (SELECT AVG(price) FROM dbo.products)

/*B) Logical operators- IN, ANY, ALL, EXISTS
     1) IN operator - checks wether a value matches any value from a list

     ex1- Show the details of orders made by customers in Germeny

*/

SELECT *

FROM dbo.orders
WHERE customerid IN (
                        SELECT 
                        customerid
                        FROM dbo.customers
                        WHERE country = 'Germany')

--Show the details of orders made by customers who are not come from Germeny

SELECT *
FROM dbo.orders
WHERE customerid IN(
                    SELECT            
                    customerid
                    FROM dbo.customers
                    WHERE country != 'Germany');

                    -- OR using NOT IN - operator
SELECT *
FROM dbo.orders
WHERE customerid NOT IN(
                    SELECT            
                    customerid
                    FROM dbo.customers
                    WHERE country = 'Germany');

 /* 3) ANY -- Operator = checks if a value matches ANY value within the list. 
 used to check if a value is true for AT LEAST One of the values in a list
   ex- find female employes whose salary is greater than the salaries of  ANY male employee 
    
 */

 SELECT *
 
 FROM dbo.employees
 WHERE gender = 'F'
 AND salary > ANY (SELECT salary FROM dbo.employees WHERE gender ='M')

 SELECT * FROM dbo.employees WHERE gender ='M'


 /*4) ALL-Operator - checks if a value matches all VALUES in the list
 
 Ex- Find female employees whose salary greater than the salaries of all male employees
 */

 SELECT *
 FROM dbo.employees
 WHERE gender = 'F' AND salary > ALL (SELECT salary FROM dbo.employees WHERE gender = 'M')


 /*5) EXIST -operator
 show details of orders made by customers in germany
 
 */

 SELECT
    o.*,
    c.country

FROM dbo.orders o
LEFT JOIN dbo.customers c
    ON o.customerid = c.customerid
WHERE c.country = 'Germany'


SELECT 
o.*,
c.customerid,
country

FROM dbo.orders o
LEFT JOIN (
        SELECT 
            country,
            customerid
        FROM dbo.customers
        WHERE country = 'Germany'
        GROUP BY country, customerid) c
ON o.customerid = c.customerid



/*using EXISTS clause*/

SELECT *

FROM dbo.orders o

WHERE EXISTS (SELECT 1
              FROM dbo.customers c
              WHERE country ='Germany'
              AND o.customerid = c.customerid)




 

 
 





 
 




 
        

 





