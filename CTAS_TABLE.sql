
/*CTAS TABLE AND TEMP TABLE
1) HOW TO CREATE TABLE USING CTAS AND HOW TO REFRESH CTAS
*/
IF OBJECT_ID ('dbo.monthly_orders') IS NOT NULL
 DROP TABLE dbo.monthly_orders;
GO

SELECT 
	DATENAME (month, orderdate) As order_month, 
	COUNT (orderid) Total_Orders
INTO dbo.monthly_orders
FROM dbo.orders
GROUP BY DATENAME (month, orderdate)

/* USE CASE 2- CREATING SNAPSHOOT*/

