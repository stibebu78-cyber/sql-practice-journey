/*WINDOW AGGREGATE FUNCTION
1) AGGREGATE FUNCTIONS 
    A) COUNT - returns the number of rows within a window
*/

SELECT 
    customerid,
    orderid,
    productid,
    sales,
    COUNT (orderid) OVER (PARTITION BY productid) As SalesCount
FROM dbo.orders

/* Note that count() can take any of the columns, COUNT(costomerid), COUNT(orderid)-..*/


/* Find the total number of orders*/

SELECT
--productid, 
--orderid,
--customerid,
--sales,
COUNT(orderid) OVER (PARTITION BY customerid)
FROM dbo.orders

/*find the total number of orders aditionally provide details such as orderid,order date*/

SELECT
 orderid,
 orderdate,
COUNT(orderid) OVER () As TotalOrders
FROM dbo.orders

/*Find total number of orders for each customer*/

SELECT
 orderid,
 orderdate,
 customerid,
 COUNT(*) OVER() TotalOrders,
COUNT(orderid) OVER (PARTITION BY customerid) As TotalOrdersByCustomers
FROM dbo.orders

/*Find the total number of customers with additional customers details*/

SELECT 
firstname,
score,
COUNT(*) OVER () As TotalCustomers,
COUNT (score) OVER () As TotalNum_Scores
FROM dbo.customers

/*USE CASE - 
   1) over all analysis
   2) category analysis
   3) quality checks-identify NULLS
   4) quality checks - identify duplicates

CHECK WEATHER THE 'TABLE ORDER' CONTAIN DUPLICATE ROW. 
TO DO SO FIRST IDENTIFY THE PK FOR THE ORDER TABLE AND CHECK FOR DUPLICATE OF PK BY IDENTIFING 
THE VALUES GREATER THAN IN THE COUNT () out put*/

SELECT 
orderid,
COUNT(orderid) OVER (PARTITION BY orderid)
FROM dbo.orders


SELECT 
orderid,
COUNT(*) OVER (PARTITION BY orderid) As checkPK
FROM orders_archive

/*this showes that orderid 4, 6 have duplicates 
to isolate the duplicates 
*/
SELECT *

FROM (

    SELECT 
    orderid,
    COUNT(*) OVER (PARTITION BY orderid) As checkPk

    FROM orders_archive
    )t WHERE checkPk >1


    /*AGGREGATE WINDOW FUNCTION - SUM ()
   Ex - find the total sells accross all orders the total sells for each product.
   Additionally provide details such as order id and order date 
    
    */
    SELECT 
        orderid,
        orderdate,
        productid,
        sales,
        SUM(sales) OVER () As TotalSales,
        SUM(sales) OVER (PARTITION BY productid) As TotalSale_ByProduct
    FROM dbo.orders

/*USE CASE FOR AGGREGATE FUNCTION - COMPARISON ANALYSIS
EX1- PART-TO WHOLE ANALYSIS FIND THE PERSONTAGE CONTRIBUTION OF EACH PRODUCTS SALE TO THE TOTAL SALES

*/

SELECT 
    orderid,
    productid,
    sales,
    SUM(sales) OVER () TotalSALE,
    ROUND(CAST(sales As Float) / SUM(sales) OVER () * 100,1)  As PersontageCONT
FROM dbo.orders

/*AGGREGATE WINDOW FUNCTION - AVG ()
EX1- FIND AVERAGE SALE FOR EACH PRODUCT BY HANDLING NULL
*/

SELECT 
    orderid,
    orderdate,
    productid,
    sales,
    AVG(COALESCE(sales,0)) OVER () AverageSale,
    AVG(COALESCE(sales,0)) OVER (PARTITION BY productid) AverageSaleByPro
FROM dbo.orders
/*HOW TO ANDEL NULLS
EX1- Find the average score of customers 
additionally provide details such as customerid, last name

*/
SELECT 
    customerid,
    lastname,
    score,
    COALESCE(score,0) As NULL_ZERO,
    AVG(score) OVER() Average_SCORE_WITH_NULL,
    AVG(COALESCE(score,0)) OVER () AVG_SC_WITHOUT_NULL

FROM dbo.customers

/*FIND ALL ORDERS WHERE SALES ARE HIGHER THAN THE AVERAGE AVERAGE SALES ACROSS ALL ORDERS

*/

SELECT*
FROM(
SELECT 
    orderid,
    productid,
    sales,
    AVG(sales) OVER() As AvgSales
FROM dbo.orders
)t WHERE sales > AvgSales

/*MIN AND MAX

*/

SELECT 
orderid,
productid,
sales,
MAX(sales) OVER() As MAX_Value,
MAX(sales) OVER(PARTITION BY productid) As MAX_ValueByProduct,
MIN(sales) OVER () As Min_Value,
MIN(sales) OVER (PARTITION BY productid) As Min_ValueByPro

FROM dbo.orders

/*SHOW THE EMPLOYEES WITH THE HIGHEST SALARY*/
SELECT *

FROM (

SELECT
    employeeid,
    firstname,
    lastname,
    salary,
    MAX(salary) OVER() Max_Salary
FROM dbo.employees
)t WHERE salary = Max_Salary

/*CALCULATE THE DEVIATION OF EACH SALE FROM BOTH THE MINIMUM AND MAXIMUM SALE AMOUNTS */

SELECT 
    orderid,
    customerid,
    sales,
    MAX(sales) OVER () Max_Sale,
    MAX(sales) OVER () - sales As devFromMax,
    MIN(sales) OVER () Min_Sale,
    sales - MIN(sales) OVER () As devFromMin
FROM dbo.orders

/*MOVING AVERAGE
EX- Calculate the moving average of sales for each product over time

*/

SELECT 
    orderid,
    productid,
    FORMAT(orderdate,'MMM') As Order_month,
    sales,
    AVG(sales) OVER (PARTITION BY productid) AVByProduct,
    AVG(sales) OVER (PARTITION BY productid ORDER BY orderdate ASC) AVByProduct
FROM dbo.orders

/*CALCULATE MOVING AVERAGE OF CELLS FOR EACH PRODUCT OVER TIME INCLUDING ONLY NEXT ORDER*/

SELECT 
    orderid,
    productid,
    orderdate,
    sales,
    AVG(sales) OVER (PARTITION BY productid) AvgByPpro,
    AVG(sales) OVER (PARTITION BY productid ORDER BY orderdate ) AvgByPpro,
    AVG(sales) OVER (PARTITION BY productid ORDER BY orderdate ROWS BETWEEN CURRENT ROW AND 1 FOLLOWING ) RollingAvg

FROM dbo.orders

/*RANK - A) INTEGER BASED RANKING FUNCTION  2) PERCENTAGE BASED RANKING FUNCTIONS
A) INTEGER BASED RANKING FUNCTION

    1) ROW_NUMBER ()
EX- RANK THE ORDERS BASED ON THEIR SALES FROM HIGHEST TO LOWEST
*/
SELECT
    orderid,
    customerid,
    sales,
    ROW_NUMBER () OVER (ORDER BY sales DESC) SalesRank_ROW
FROM dbo.orders

/*2) RANK ()  3) DENSE_RANK ( )
Ex- RANK THE ORDERS BASED ON THEIR SALES FROM HIGHEST TO LOWEST
*/

SELECT
    orderid,
    customerid,
    sales,
    ROW_NUMBER () OVER (ORDER BY sales DESC) SalesRank_ROW,
    RANK() OVER (ORDER BY sales DESC) Rank,
    DENSE_RANK() OVER (ORDER BY sales DESC) DenseRANK
FROM dbo.orders

/* ROW_NUMBER use cases 1) TOP- N ANALYSIS 

FIND THE TOP HIGHEST SALES FOR EACH PRODUCT */
SELECT *
FROM (

SELECT
    orderid, 
    productid,
    sales,
    ROW_NUMBER() OVER (PARTITION BY productid ORDER BY sales DESC) RankByProduct
FROM dbo.orders
)t WHERE RankByProduct = 1

/*2) BOTOM-N-ANALYSIS
EX- FIND THE LOWEST 2 CUSTOMERS BASED ON THEIR TOTAL SALES 
*/
SELECT *

FROM (

SELECT 
    customerid,
    SUM(sales) TotalSales,
    ROW_NUMBER() OVER (ORDER BY SUM(sales) )As RankTotalSale
FROM dbo.orders
GROUP BY customerid
)t WHERE RankTotalSale<=2

/*3) GENERATE UNIQUE IDS
EX- Assign unique IDs to the rows of the 'order archive table' 
USING ROW_ORDER
*/

SELECT 
ROW_NUMBER () OVER(ORDER BY orderid, orderdate)UniqueId,
*
FROM dbo.orders_archive

/*4) IDENTIFY DUPLICATES- Identify duplicates in 
order archive and return a clean result without any duplicates*/

SELECT *

FROM (
SELECT 
ROW_NUMBER () OVER (PARTITION BY orderid ORDER BY creationtime DESC) RN,
*
FROM dbo.orders_archive
)t WHERE RN =1

/*From the above identify the bad data and report to the source to check*/

SELECT *

FROM (
SELECT 
ROW_NUMBER () OVER (PARTITION BY orderid ORDER BY creationtime DESC) RN,
*
FROM dbo.orders_archive
)t WHERE RN > 1

/*ROW FUNC - NTILE*/

SELECT 
orderid,
sales,
NTILE(3) OVER (ORDER BY sales DESC) ThreeBucket,
NTILE(2) OVER (ORDER BY sales DESC) TwoBucket,
NTILE(1) OVER (ORDER BY sales DESC) OneBucket
FROM dbo.orders

/*NTILE - USE CASE 
  1) data segmentation for data analyst 
  EX. Segement all orders into 3 categories as high, midium and low sales
*/
SELECT *,

CASE 
 WHEN Buckets =1 THEN 'HIGH'
 WHEN Buckets =2 THEN 'MEDIUM'
 WHEN Buckets = 3 THEN 'LOW'
END saleSegmentation
FROM (

SELECT 
    orderid,
    customerid,
    sales,
    NTILE(3) OVER (ORDER BY sales DESC) Buckets
FROM dbo.orders
)t

/*NTILE USE CASE 2- EQUALIZING LOAD - For data engenier
Ex- In order to export the data, divide the orders into two groups 
*/

SELECT 
 NTILE(2) OVER (ORDER BY orderid) Buckets,
 *
FROM dbo.orders

/*PERCENTAGE BASED RANK FUNCTIONS
   1) CUME_DIST ()
    2) PERCENT_RANK

EX- FIND THE PRODUCTS THAT FALL WITHIN THE HIGHEST 40% of prices
*/
SELECT *,
CONCAT (DistRank *100, '%') DistRankPercent

FROM (

SELECT 
product,
price,
CUME_DIST () OVER (ORDER BY price DESC) DistRank
FROM dbo.products
)t WHERE DistRank < = 0.4

/*WHAT ABOUT PERCENT RANK*/

SELECT *,
CONCAT (DistRank *100, '%') DistRankPercent

FROM (

SELECT 
product,
price,
PERCENT_RANK () OVER (ORDER BY price DESC) DistRank
FROM dbo.products
)t WHERE DistRank < = 0.4

/*WINDOW VALUE FUNCTION
  1) LEAD ()
  2) LAG ()
  3) FIRST_VALUE ()
  4) LAST_VALUE ()

LEAD - MOM - MONTH-OVER-MONTH ANALYSIS

EX- Analyze the month - over -month performance by finding the percentage change 
in sales betwen the current and previous month. 
THIS IS TIME SERIES ANALYSIS - The process of analyzing a data to understand patterns, trends and behevior 
*/

SELECT *,
LAG (TotalSaleMonth,1,0) OVER(ORDER BY TotalSaleMonth DESC) PrevMonth

FROM (

SELECT 
    MONTH(orderdate) MONTH,
    SUM(sales) TotalSaleMonth
FROM dbo.orders
GROUP BY MONTH(orderdate)
)t 
-- OR
SELECT *,
 CurrentMontSale - PrevMonthSale As MOM_Change, 
 ROUND(CAST((CurrentMontSale - PrevMonthSale) As Float)/PrevMonthSale *100,2) As Percent_MOM_Change
FROM (

SELECT 
    MONTH(orderdate) MONTH, 
    SUM(sales) CurrentMontSale,
    LAG (SUM(sales)) OVER (ORDER BY MONTH(orderdate)) PrevMonthSale
FROM dbo.orders
GROUP BY MONTH(orderdate)
)t

/*LEAD FUNCTION - CUSTOMER RETANTION ANALYSIS
EX- Analyze customer loyality by ranking customers based on average number of days between orders
*/

SELECT 
    customerid,
    AVG(DaysUntilNextOrder) AvgDays,
    RANK() OVER (ORDER BY COALESCE (AVG(DaysUntilNextOrder), 99999)) RankAvg
FROM (
    SELECT  
        orderid,
        customerid,
        orderdate CurrentOrderDate,
        LEAD(orderdate) OVER(PARTITION BY customerid ORDER BY orderdate) As NextOrderDate,
        DATEDIFF(day,orderdate,LEAD(orderdate) OVER(PARTITION BY customerid ORDER BY orderdate)) As DaysUntilNextOrder
    FROM dbo.orders
--ORDER BY customerid, orderdate
)t
GROUP BY customerid

/*FIRST_VALUE/LAST_VALUE
ex USE CASE1- COMPARE EXTERIMES. Find the lowest and highest sales for each product

*/

SELECT
    orderid,
    productid,
    sales,
    FIRST_VALUE(sales) OVER (PARTITION BY productid ORDER BY sales) As LowestSale,
    LAST_VALUE(sales) OVER (PARTITION BY productid ORDER BY sales ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING) As HigestSale,
    FIRST_VALUE(sales) OVER (PARTITION BY productid ORDER BY sales DESC) As HighestSaleMethod2,
    MIN(sales) OVER (PARTITION BY productid) As LowestSaleMeth2,
    MAX(sales) OVER (PARTITION BY productid) As HighestSaleMethod3
FROM dbo.orders
/*
Find the lowest and highest sales for each product
FIND THE DIFFERENCE IN SALE BETWEEN THE CURRENT AND THE LOWEST SALE

*/

SELECT
    orderid,
    productid,
    sales As CurrentSale,
    FIRST_VALUE(sales) OVER (PARTITION BY productid ORDER BY sales) As LowestSale,
    LAST_VALUE(sales) OVER (PARTITION BY productid ORDER BY sales ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING) As HigestSale,
    sales - FIRST_VALUE(sales) OVER (PARTITION BY productid ORDER BY sales) As DiffB_C_S
FROM dbo.orders












