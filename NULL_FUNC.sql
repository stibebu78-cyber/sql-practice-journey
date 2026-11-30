
/*HOW TO HANDLE NULLS IN DB
NULL FUNCTIONS

1) ISNULL() - replace a null with a specific value
ISNULL(value, replacement_value)
*/

SELECT
	shipaddress,
	billaddress,
	ISNULL(shipaddress, 'unknown') As to_unknown, 
	ISNULL(shipaddress, billaddress) As to_billingAdress
FROM dbo.orders

/*2) COALESCE- returns the first non null value from a list
COALESCE (value1, value2, value3,...)

*/

SELECT 
	shipaddress,
	billaddress,
	COALESCE(shipaddress, billaddress, 'unknown')
FROM dbo.orders

/*USE CASE- FIND THE AVERAGE SCORE OF THE CUSTOMERS*/

SELECT 
  score,
  COALESCE(score, 0), 
  AVG(score) OVER() AvrScore1,
  AVG(COALESCE(score, 0)) OVER() AvrScore2
FROM dbo.customers

/* Display the full name of customers in a single field
   by merging their first and last name. add 10 bonus points to each customers score

*/

SELECT 
	customerid,
	firstname,
	lastname,
	COALESCE(lastname,'') As LastName,
	firstname + '' +COALESCE(lastname,' ') As Fullname,
	score,
	COALESCE(score,0),
	COALESCE(score,0) + 10 As ScoreWithBonus
FROM dbo.customers

/*HANDLING NULLS- SORTING DATA- Handle NULLS before sorting data 
Example- Sort customers from lowest to highest scores with NULLS apearing last values 

method 1
*/

SELECT
	customerid,
	score,
	COALESCE(score,999999)
FROM dbo.customers
ORDER BY COALESCE(score,999999)

-- method2-more proffesional way
SELECT 
	customerid,
	score,
	CASE WHEN SCORE IS NULL THEN 1 ELSE 0 END flag
FROM dbo.customers
ORDER BY CASE WHEN SCORE IS NULL THEN 1 ELSE 0 END, score

/*NULLIF:
Compare two expressions and returns:
   -NULL, If they are equal
   - first value, if they are not equal
*/ 

/*NULLIF use case-division by zero - preventing the error of dividing by zero.
Find the sales price for each order by dividing the sales by quantity 
*/

SELECT 
	orderid,
	sales,
	quantity,
	sales/quantity  As price
FROM dbo.orders

SELECT 
	orderid,
	sales,
	quantity,
	sales/NULLIF(quantity,0)  As price
FROM dbo.orders


/*IS NULL( )  and IS NOT NULL( ) functions

A) IS NULL use case 1- 
     1) filtering data-searching for missing information.
	 example- identify the customers who have no scores
*/

SELECT 
	customerid,
	score
FROM dbo.customers

SELECT 
	customerid,
	firstname + '  ' + lastname As FULL_NAME,
	score As [Those With NUll Score]

FROM dbo.customers
WHERE score IS NULL
-- Show list of all customers who have scores

SELECT 
customerid, 
firstname + ' ' + lastname As FULLNAME,
score

FROM dbo.customers
WHERE score IS NOT NULL

/*IS NULL USE CASE 2 - ANTI JOIN - Finding the unmached rows between two tables
example - list details of customers who have not placed any orders
*/

SELECT 
c.*,
o.orderid
FROM dbo.customers As c
LEFT JOIN dbo.orders As o
ON c.customerid = o.customerid
WHERE o.customerid IS NULL

/* NULL vs EMPTY STRING vs BLANK SPACE*/

WITH orders As (
	SELECT 1 id, 'A' Catagory UNION
	SELECT 2, NULL UNION
	SELECT 3, '' UNION
	SELECT 4, '  '

)
SELECT *,
DATALENGTH(Catagory) As CatagoryLength
FROM orders

/*For id 3 and 4 the catagory is empty space, looks same type but are different. 
check for the data length as above to know weather it is empty string or blank space*/

-- DATA POLICY -TRIM
WITH orders As (
	SELECT 1 id, 'A' Category UNION
	SELECT 2, NULL UNION
	SELECT 3, '' UNION
	SELECT 4, '  '

)
SELECT *,
DATALENGTH(Category) As CategoryLength,
DATALENGTH(TRIM(Category)) As policy1

FROM orders

/* data policy 2- change both to NULL*/

WITH orders As 
(
	SELECT 1 id, 'A' Category UNION
	SELECT 2, NULL UNION
	SELECT 3, '' UNION
	SELECT 4, '  '

)
SELECT 
*,
TRIM(Category) As policy1,
NULLIF(TRIM(Category),'') As policy2
FROM orders

/*Data policy 3- convert null to a defalt value- use COALEASCE */

WITH orders As 
(
	SELECT 1 id, 'A' Category UNION
	SELECT 2, NULL UNION
	SELECT 3, '' UNION
	SELECT 4, '  '

)
SELECT 
*,
TRIM(Category) As policy1,
NULLIF(TRIM(Category),'') As policy2,
COALESCE(NULLIF(TRIM(Category),''),'Unknown')  As policy3
FROM orders

