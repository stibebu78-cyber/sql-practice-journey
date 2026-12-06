
/*A) Non-Recursive CTE:
   1) standalone

  step 1-  find the total sales per customer

*/

/*WITH CTE_Total_Sales AS (

SELECT 
	customerid,
	SUM(sales) Total_Sales 
FROM dbo.orders
GROUP BY customerid)

SELECT
	c.customerid,
	c.firstname,
	c. lastname,
	cts.Total_Sales

FROM dbo.customers c
LEFT JOIN CTE_Total_Sales cts
ON cts.customerid = c.customerid
ORDER BY customerid*/

/*NOTE THAT ORDER BY is used only in the main quary not in the cte*/


WITH CTE_Total_Sales AS (

SELECT 
	customerid,
	SUM(sales) Total_Sales 
FROM dbo.orders
GROUP BY customerid)

/*step2- find the last order date for each customer*/

,CTE_last_order AS(
	SELECT 
		customerid,
		MAX(orderdate) AS Last_Order
	FROM dbo.orders
	GROUP BY customerid

)

/*Step 3 - rank customers based on total sales per customer*/
, CTE_Customers_Rank AS 
(
	SELECT 
		customerid,
		Total_Sales,
		RANK() OVER(ORDER BY Total_Sales DESC) As Customer_Rank
	FROM CTE_Total_Sales
)

/*Step 4- segment the customers based on their total sales*/
, CTE_Customer_Segment AS(
SELECT 
customerid,
CASE WHEN Total_Sales > 100 THEN 'HIGH'
     WHEN Total_Sales > 50 THEN 'MEDIUM'
	 ELSE 'LOW'
END Customer_Segments
FROM CTE_Total_Sales

)
-- Main quary 

SELECT
	c.customerid,
	c.firstname,
	c. lastname,
	cts.Total_Sales,
	clo.last_order,
	ccr.Customer_Rank,
	ccs.Customer_Segments

FROM dbo.customers c
LEFT JOIN CTE_Total_Sales cts
ON cts.customerid = c.customerid
LEFT JOIN CTE_last_order clo
ON clo.customerid = c.customerid
LEFT JOIN CTE_Customers_Rank ccr
ON ccr.customerid = c.customerid
LEFT JOIN CTE_Customer_Segment ccs
ON ccs.customerid = c.customerid


/*B) Recursive CTE - Self referencing query that repeatdly processes/iterates data 
until a specific condition is met  
Task1- Generate a sequence of numbers from 1 to 20

*/

WITH Series AS (
-- ANCHOR QUERY (1st step)
SELECT 
1 As MyNumber 

UNION ALL
 -- Recursive Query

 SELECT 
 MyNumber + 1
 FROM Series
 WHERE MyNumber < 1000
)
-- Main query

SELECT *
FROM Series
OPTION (MAXRECURSION 5000)

/*TASK2- Show the employee hirarchy by displaying each employee's 
level within the organization */

-- ANCHOR QUERY ( manager id NULL boss)
WITH CTE_Emp_Hierarchy AS (
SELECT 
	employeeid,
	firstname,
	managerid,
	1 As Level
FROM dbo.employees
WHERE managerid IS NULL
UNION ALL
--Recursive query 
SELECT
	e.employeeid,
	e.firstname,
	e.managerid,
	Level +1 
FROM dbo.employees As e
INNER JOIN CTE_Emp_Hierarchy ceh
ON e.managerid = ceh.employeeid

)

-- Main query 
SELECT 
*
FROM CTE_Emp_Hierarchy