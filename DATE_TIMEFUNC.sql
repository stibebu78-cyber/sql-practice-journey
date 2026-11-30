
/*DATE AND TIME FUNCTION 
EXTRACTION:
    - YEAR(-), MONTH(-), DAY(-)
	- DATEPART(-,-)
	- DATENAME(-,-)

FORMAT(), CONVERT(), CAST()

*/
-- FIRST METHODS OF GETTING DATE AND TIME

SELECT *
FROM dbo.orders

/*1) geting date and time from the data base */
SELECT 
orderdate,
shipdate,
creationtime
FROM dbo.orders

/*2) HARDCODED DATE- manual entery of date*/
SELECT
creationtime,
'2026-11-29' As hardcoded
FROM dbo.orders

/*3) the 3rd method of having date and time in our database is using 
GETDATE() function
*/
SELECT
customerid,
GETDATE() Today
FROM dbo.orders

-- PART 2- DATE AND TIME MANIPULATION
/*1) PART EXTRACTION */

--A) YEAR ()- RETERNS THE YEAR FROM THE DATE

SELECT
creationtime,
YEAR(creationtime) As YEAR,
MONTH(creationtime) As MONTH,
DAY(creationtime) As DAY
FROM dbo.orders

SELECT
MONTH(orderdate),
COUNT(*)
FROM dbo.orders
GROUP BY MONTH(orderdate)

/* the above method works only for the 3 date times(year, month, day). 
The function  below(DATEPART) works for extraction of all date times */

-- 1) DATEPART - EXTRACTION OF YEAR, MONTH, DAY, HOUR,..

SELECT 
creationtime,
DATEPART(YEAR, creationtime) As YEAR,
DATEPART(MONTH,GETDATE()) As current_month,
DATEPART(MONTH,creationtime) As month,
DATEPART(DAY,creationtime) As DAY,
DATEPART(HOUR,creationtime) As HOUR,
DATEPART(MINUTE,creationtime) As MINUTE,
DATEPART(SECOND,creationtime) As SECONDS,
DATEPART(QUARTER,creationtime) As QUARTER,
DATEPART(WEEKDAY,creationtime) As WEEKDAY
FROM dbo.orders

/*DATENAME - GIVES THE NAME OF THE PART - mainly used to identify the names of the months, and the weekday. 
 for the others:year, hour, minutes write by number as DATEPART */
SELECT 
creationtime,
DATENAME(year, creationtime) As year_dm,
DATENAME(month, creationtime) As month_dm,
DATENAME(WEEKDAY, creationtime) As WEEKDAY_dm,
DATENAME(QUARTER, creationtime) As QUARTER_dm,
DATENAME(MINUTE, GETDATE()) As current_time_MINUTE
FROM dbo.orders

-- DATETRUNC -TRUNCATE THE DATE TO SPECIFIC PART

SELECT 
	creationtime,
	DATETRUNC(year, creationtime),
	DATETRUNC(month, creationtime),
	DATETRUNC(hour, creationtime),
	DATETRUNC(MINUTE, creationtime)
FROM dbo.orders

-- how to apply DATETRUNC for data analysis
SELECT 
creationtime,
COUNT(*)
FROM dbo.orders
GROUP BY creationtime

SELECT 
DATETRUNC(month,creationtime),
COUNT(*)
FROM dbo.orders
GROUP BY DATETRUNC(month,creationtime)

-- year level
SELECT 
DATETRUNC(year,creationtime),
COUNT(*)
FROM dbo.orders
GROUP BY DATETRUNC(year,creationtime)

-- hour level
SELECT 
DATETRUNC(hour,creationtime),
COUNT(*)
FROM dbo.orders
GROUP BY DATETRUNC(hour,creationtime)

-- minute level
-- year level
SELECT 
DATETRUNC(MINUTE,creationtime),
COUNT(*)
FROM dbo.orders
GROUP BY DATETRUNC(MINUTE,creationtime)

-- EOMONTH - Returns the last day of a month

SELECT
creationtime,
EOMONTH(creationtime) As end_month,
CAST(DATETRUNC(month,creationtime) As DATE) begining_month
FROM dbo.orders

/*USE CASES OF DATE EXTRACTION
1) DATA AGREGATION - to report amount of sells by year, quarter, month
EX- HOW MONEY ORDERS PLACED EACH YEAR
*/

SELECT 
YEAR(orderdate),
COUNT(*)
FROM dbo.orders
GROUP BY YEAR(orderdate)

--Ex2- how money orders placed each ear, month

SELECT 
MONTH(orderdate) As month,
COUNT(*)As nrorders
FROM dbo.orders
GROUP BY MONTH(orderdate) 

SELECT 
DATENAME(MONTH,orderdate) As month,
COUNT(*)As No_of_orders
FROM dbo.orders
GROUP BY DATENAME(MONTH,orderdate)

/*2) DATA FILTERING IS ANOTHER USE CASE OF DATE EXTRACTION
EX1- SHOW ALL ORDERS THAT WERE PLACED DURING THE MONTH OF FEBRUARY
*/

SELECT
	DATENAME(month,orderdate) As month,
	COUNT(*) As NOF_orders
FROM dbo.orders
GROUP BY DATENAME(month,orderdate)
HAVING DATENAME(month,orderdate)='February'

-- an other way doing it

SELECT *
FROM dbo.orders
WHERE MONTH(orderdate)=2

SELECT 
'YEAR' As datepart,
DATEPART(year,GETDATE()) As datepart_output,
DATENAME(year,GETDATE()) As datepart_output,
DATETRUNC(year, GETDATE()) As Datetrunc_output
UNION ALL
SELECT 
'MONTH' As datepart,
DATEPART(month,GETDATE()) As datepart_output,
DATENAME(month,GETDATE()) As datename_output,
DATETRUNC(month, GETDATE()) As Datetrunc_output
UNION ALL
SELECT
'DAY' As datepart,
DATEPART(day,GETDATE()) As datepart_output,
DATENAME(WEEKDAY,GETDATE()) As datename_output,
DATETRUNC(day, GETDATE()) As Datetrunc_output

UNION ALL

SELECT 
'YY' As datepart,
DATEPART(yy,GETDATE()) As datepart_output,
DATENAME(yy, GETDATE()) As datename_output,
DATETRUNC(yy, GETDATE()) As Datetrunc_output

/*DATE AND TIME - PART 2 - FORMAT AND CASTING*/

SELECT *
FROM orders

/*A) FORMAT*/
SELECT 
creationtime,
FORMAT(creationtime,'dd') As dd,
FORMAT(creationtime,'ddd') As ddd,
FORMAT(creationtime, 'dddd') As dddd,
FORMAT(creationtime,'MM') As MM,
FORMAT(creationtime,'MMM') As MMM,
FORMAT(creationtime, 'MMMM') As MMMM,
FORMAT(creationtime, 'yyyy') AS year
FROM dbo.orders

--  CHANGE FROM STD TO 'USA' FORMAT
SELECT 
creationtime,
FORMAT(creationtime, 'MMM-dddd-yyyy') As USA_FORMAT,
FORMAT(creationtime, 'dd-MM-yyyy') As EUR_FORMAT,
FORMAT(creationtime, 'MM-yyyy-ddd') 
FROM dbo.orders

-- Show the creationtime using the following format:
-- Day Wed Jan Q1 2025,12:34:56
SELECT 
orderid,
creationtime,
'Day',
FORMAT(creationtime,'ddd') As dd,
FORMAT(creationtime,'MMM') As mm,
'Q1' As q,
FORMAT(creationtime,'yyyy') As year,
FORMAT(creationtime,'hh:mm:ss') As time
FROM dbo.orders

/* THE CORRECT VERSION OF THE ABOVE*/
SELECT 
orderid,
'Day ' + FORMAT(creationtime,'ddd MMM ') + 'Q ' + DATENAME(quarter,creationtime) + '' +
 FORMAT(creationtime, 'yyyy hh:mm:ss tt') AS custome_format

FROM dbo.orders

/*AGGREGATION USING THE FORMAT*/

SELECT 
	FORMAT(orderdate,'MMM yy') As Month,
	COUNT(*) As Numb_count
FROM dbo.orders
GROUP BY FORMAT(orderdate,'MMM yy')

/*DATE STANDARDIZATION*/
-- Convert - converts value  data type to another datatype
SELECT 
CONVERT(INT, '123') As [String to INT CONVERT],
CONVERT(DATE, '2025-08-20') As [String to date CONVERT],
CONVERT(VARCHAR,creationtime,32) As [USA Std.style:32],
CONVERT(VARCHAR,creationtime,34) As [EUR Std.style:34]
FROM dbo.orders

/*CAST FUNCTION*/

SELECT 
CAST('123' AS INT) As[String to INT],
CAST('2025-10-25' AS DATE) As [string to date],
CAST ('2025-10-25' AS DATETIME2),
CAST(creationtime AS DATE) As [datetime to date],
CAST(orderdate AS VARCHAR)
FROM dbo.orders

/*DATE CALCULATION 6:35:49
1) DATEADD()
   DATEADD(part, interval, date)

*/

SELECT 
orderdate,
DATEADD(year,3, orderdate) As [3 years added],
DATEADD(year, -3, orderdate) As [3 years subtracted],
DATEADD(month, -3, orderdate) As [3 month subtracted],
DATEADD(day, 10, orderdate) As [10 days added]
FROM dbo.orders

-- 2) DATEDIFF - ALLOW US TO FIND THE DIFFERENCES BETWEEN TWO DATES

-- DATEDIFF(part, start date, end date)

SELECT
orderdate,
shipdate,
	DATEDIFF(year, orderdate, shipdate),
	DATEDIFF(month, orderdate, shipdate),
	DATEDIFF(day, orderdate, shipdate)
FROM dbo.orders

-- EX2- CALCULATE THE AGE OF EMPLYOES
SELECT
employeeid,
birthdate,
DATEDIFF(year, birthdate,GETDATE()) As [Age of employee] 
FROM dbo.employees

-- ex2- find the average shiping duration in days for each month

SELECT
	-- MONTH(orderdate)
	DATENAME(month, orderdate) As month,
	AVG(DATEDIFF(day, orderdate, shipdate)) As [AVG shipingduration in days]
FROM dbo.orders
GROUP BY DATENAME(month, orderdate) 
--GROUP BY MONTH(orderdate)

-- ex3-TIME GAP ANALYSIS-find the number of days between each order and previous order

SELECT
orderid,
orderdate,
LAG(orderdate) OVER(ORDER BY orderdate) As previiousOrderDate,
DATEDIFF(day, LAG(orderdate) OVER(ORDER BY orderdate), orderdate)
FROM dbo.orders

/*VALIDATION 
   ISDATE()
*/
SELECT
ISDATE('123'),
ISDATE('2025-10-25'),
ISDATE('25-10-2025'),
ISDATE('2025'),
ISDATE('08')

SELECT 
orderdate,
ISDATE(orderdate),
CASE WHEN ISDATE(orderdate) = 1 THEN CAST(orderdate AS DATE)
END NewOrderDate

FROM 
(
SELECT '2025-5-25' As orderdate UNION
SELECT '2025-08-18'UNION
SELECT '2025-08-23'UNION
SELECT '2025-08'

)t




