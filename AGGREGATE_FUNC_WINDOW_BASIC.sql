
/*AGGREGATE FUNCTIONS:
  1) COUNT ()
  2) SUM ()
  3) AVG ()
  4) MAX ()
  5) MIN ()
WINDOW BASICS
*/

SELECT 
 --orderid,
  --customerid,
   -- orderdate,
 --sales,
 -- find the total number of orders
 COUNT(*) As NumOfOrders,--OVER()
 -- find the total sale  of all ordrs 
 SUM (sales) As TotalSales,
 
 -- find the average sale of all orders
 AVG(sales) As AvgSales,
 --find the max sale of all orders
 MAX(sales) As MaxSales,
 -- find the minimum sale of all orders
 MIN(sales) As MinSales
FROM dbo.orders
-- you can break those big numbers in to more details using group by
--GROUP BY customerid
--GROUP BY orderdate


/*WINDOW FUNCTION 
Why we need window function?
Why group by is not enough?

FIND THE TOTAL SALES ACROSS ALL ORDERS
*/

SELECT *
	--SUM(sales) 
FROM dbo.orders


SELECT 
	orderid,
	customerid,
	sales,
	SUM(sales) OVER () As total_sale
FROM dbo.orders

/*FIND TOTAL SALE FOR EACH PRODUCT*/

SELECT 
--orderid,
customerid,
--productid,
SUM(sales) As TotalSalesByCustomer
FROM dbo.orders
--GROUP BY productid
GROUP BY customerid

/*FIND THE TOTAL SALES FOR EACH PRODUCT ADDITIONALLY PROVIDE 
DETAILS SUCH AS ORDER ID AND ORDER DATE*/

SELECT 
orderid,
orderdate,
productid,
customerid,
SUM(sales) OVER(PARTITION BY productid) As TotalSale
FROM dbo.orders

/*Find the total sales for each product. Additionally provide details 
such as orderid and order date
 1) PARTITION BY

*/

SELECT 
	orderid, 
	orderdate,
	productid,
	sales,
	SUM(sales) OVER () [total sales of ten row],
	SUM(sales) OVER (PARTITION BY productid) As TotalSalesByPRODUCT
FROM dbo.orders

/*EX2- Find the total sales for each combination of product and order status*/

SELECT 
	orderid, 
	orderdate,
	productid,
	orderstatus,
	sales,
	SUM(sales) OVER () [total sales of ten row],
	SUM(sales) OVER (PARTITION BY productid) As TotalSalesByPRODUCT,
	SUM(sales) OVER (PARTITION BY productid, orderstatus) As SalesByProductStatus
FROM dbo.orders

/*2) ORDER BY INSIDE WINDOW FUNC. RANK ( )
  EX- Rank each order based on sales from highest to lowest additionally provide 
  details such as orderid and order date
*/

SELECT
 orderid, 
 orderdate,
 sales,
 RANK() OVER (ORDER BY sales DESC) As SalesRank
FROM dbo.orders
--ORDER BY sales DESC

/*FRAME CLAUSE
EX- 

*/

SELECT 
orderid,
orderdate,
orderstatus,
sales,
SUM(sales) OVER (),
SUM(sales) OVER(PARTITION BY orderstatus ORDER BY orderdate)
FROM dbo.orders

-- ADD FRAME CLAUSE
SELECT 
orderid,
orderdate,
orderstatus,
sales,
SUM(sales) OVER (),
SUM(sales) OVER(PARTITION BY orderstatus ORDER BY orderdate
ROWS BETWEEN CURRENT ROW AND 2 FOLLOWING) As TotalSales
FROM dbo.orders

/*COMPACT FRAM OR SHORT CUT*/
SELECT 
orderid,
orderdate,
orderstatus,
sales,
SUM(sales) OVER (),
SUM(sales) OVER(PARTITION BY orderstatus ORDER BY orderdate
ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) As TotalSales
FROM dbo.orders

/*MORE COMPACT FRAM*/
SELECT 
orderid,
orderdate,
orderstatus,
sales,
SUM(sales) OVER (),
SUM(sales) OVER(PARTITION BY orderstatus ORDER BY orderdate
ROWS 2 PRECEDING) As TotalSales
FROM dbo.orders

/*DEFAULT FRAME*/

SELECT 
orderid,
orderdate,
orderstatus,
sales,
SUM(sales) OVER (),
SUM(sales) OVER(PARTITION BY orderstatus ORDER BY orderdate) As TotalSales
FROM dbo.orders

/*COMPARE THE ABOVE WITH OUT FRAME WITH THE FOLLOWING THEN KNOW THE DEFAULT FRAME:
         (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW). that is why the total sales 
		 for each order status like for each delivery is different. 
		 the default frame works only when it followes ORDER BY

*/

SELECT 
orderid,
orderdate,
orderstatus,
sales,
SUM(sales) OVER (),
SUM(sales) OVER(PARTITION BY orderstatus ORDER BY orderdate) As TotalSales,
SUM(sales) OVER(PARTITION BY orderstatus ORDER BY orderdate
ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) As TotalSales
FROM dbo.orders

/*RULES AND LIMITATIONS OF WINDOW FUNCTION
RULE 3- SQL excute window function after WEHERE CLAUSE

EX- FIND THE TOTAL SALE FOR EACH ORDER STATUS ONLY FOR TWO PRODUCTS 101 AND 102.

First the where clause is excuted followed by the sum.first filtering then aggregation
*/
SELECT 
	orderid,
	productid,
	orderstatus,
	sales,
	SUM(sales) OVER (PARTITION BY orderstatus)
FROM dbo.orders
WHERE productid IN (101,102)

/*RULE 4
EX- RANK CUSTOMERS BASED ON THEIR TOTAL SALES
  GROUP BY - FOR TOTAL SALES
  WINDOW FUNC , RANK()- to rank customers

*/

SELECT 
customerid,
SUM (sales) TotalSales,
RANK () OVER (ORDER BY SUM (sales) DESC) As RankCustomers
FROM dbo.orders
GROUP BY customerid






