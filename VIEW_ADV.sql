
/*
VIEW 
TASK1. FIND THE RUNNING TOTAL OF SALES EACH MONTH
*/

/*WITH CTE_monthly_summary AS 
(
	SELECT 
		DATETRUNC(MONTH, orderdate) ordermonth,
		SUM(sales)totalsales,
		COUNT(orderid)totalorder,
	    SUM(quantity) totalquantity
	FROM dbo.orders
	GROUP BY DATETRUNC(month, orderdate)
)

SELECT 
	ordermonth,
	totalsales,
	
	SUM(totalsales) OVER(ORDER BY ordermonth) As runningtotal
FROM CTE_monthly_summary*/

/*if you think the above logic is useful and every one can 
access it and if we do not have to repeat the same aggregation again and again*/

/*CREATE VIEW V_Monthly_Summary AS
(
SELECT 
			DATETRUNC(MONTH, orderdate) ordermonth,
			SUM(sales)totalsales,
			COUNT(orderid)totalorder,
			SUM(quantity) totalquantity
	FROM dbo.orders
	GROUP BY DATETRUNC(month, orderdate)
)

SELECT *
FROM dbo.V_Monthly_Summary

-- ACESS TABLE DIRECTLY FROM VIEW WITH OUT DOING  AGGREGATIONS AGAIN
SELECT 
	ordermonth,
	totalsales,	
	SUM(totalsales) OVER(ORDER BY ordermonth) As runningtotal
FROM dbo.V_Monthly_Summary*/

/*HOW TO REPLACE OR MODIFY LOGIC INSIDE VIEW?*/


/* TASK - provide view that combines details from orders, products,customers and employees  */
	
/*CREATE VIEW V_Order_Details AS(	
	SELECT 
		o.orderid,
		o.orderdate,
		p.product,
		p.category,
		COALESCE(c.firstname,'') + ' ' + COALESCE (c.lastname,'') As Customer_Name,
		--productid,
		--customerid,
		--salespersonid
		o.sales,
		o.quantity,
		c.country As Customer_country,
		COALESCE (e. firstname,'') + ' ' + COALESCE (e.lastname, '') As Sales_Name,
		e.department
	FROM dbo.orders o
	LEFT JOIN dbo.products P
	ON p.productid = o.productid
	LEFT JOIN dbo.customers c
	ON c.customerid = o.customerid
	LEFT JOIN dbo.employees e
	ON o.salespersonid = e.employeeid)

	SELECT *
	FROM dbo.V_Order_Details*/

/*VIEW USE CASE 3- USE VIEW TO INFORCE SECURITY AND PROTECT SENSETIVE DATA BY HIDING COLUMNS AND ROWS FROM TABLES
Provide a view for EU sales team that combines details from all tables and excludes data related to the USA

*/
CREATE VIEW V_Order_Details_EU AS(
SELECT 
		o.orderid,
		o.orderdate,
		p.product,
		p.category,
		COALESCE(c.firstname,'') + ' ' + COALESCE (c.lastname,'') As Customer_Name,
		--productid,
		--customerid,
		--salespersonid
		o.sales,
		o.quantity,
		c.country As Customer_country,
		COALESCE (e. firstname,'') + ' ' + COALESCE (e.lastname, '') As Sales_Name,
		e.department
	FROM dbo.orders o
	LEFT JOIN dbo.products P
	ON p.productid = o.productid
	LEFT JOIN dbo.customers c
	ON c.customerid = o.customerid
	LEFT JOIN dbo.employees e
	ON o.salespersonid = e.employeeid
	WHERE c.country !='USA')

/*USE CASE 4- */



