

/*USE CASES OF CASE STATEMENT
CASE STATEMENT - Main purpose data transformation: drive new information.
creat new column based on existing data

1) catagorizing data
EX- CREATE report showing total sells for each of the following categories:
HIGH:> 50,  MEDIUM: 20-50,  LOW: 20 or less.sort the categories from highest sell to lowest
*/
SELECT
Category,
SUM(sales) As TotalSales
    FROM (
    SELECT 
    orderid,
    sales,
    CASE WHEN sales > 50 THEN 'HIGH' 
         WHEN sales > 20 THEN 'MEDIUM' 
         ELSE 'LOW' 
    END Category
    FROM dbo.orders
)t
GROUP BY Category
ORDER BY Totalsales DESC

/*2nd USE CASE - MAPPING: transform values from one form to anothe
ex1- retrive employee details with gender displayed as full text
*/

SELECT 
    employeeid,
    firstname,
    lastname,
    gender,
    CASE
        WHEN gender = 'M' THEN 'Male'
        WHEN gender = 'F' THEN 'Female'
        ELSE 'UNSPECIFIED'
    END As gender_fullText
FROM dbo.employees

/*EX2- retrive customer detail with abevated country codee*/

SELECT *,
CASE
    WHEN country = 'USA' THEN 'US'
    WHEN country = 'Germany' THEN 'DE'
    ELSE 'n/a'
END As ContAbb
FROM dbo.customers
SELECT DISTINCT country
FROM dbo.customers
/*CASE STATEMENT - QUICK FORM*/

SELECT *,
CASE country
    WHEN 'USA' THEN 'US'
    WHEN 'Germany' THEN 'DE'
    ELSE 'n/a'
END As ContAbb
FROM dbo.customers
SELECT DISTINCT country
FROM dbo.customers

/*USE CASE - HANDLING NULLS- Replace NULLS with specific value.
Ex- Find the average score of customers and trat NULLS as 0.
Additionally provide details like customer id, and last name
*/

SELECT 
    customerid, 
    lastname,
    score,
    AVG(score) OVER () As Average_score,
    CASE
        WHEN score IS NULL THEN 0
        ELSE score
    END As clean_Score,
    
    AVG(CASE
        WHEN score IS NULL THEN 0
        ELSE score
    END) OVER () clean_Avg
FROM dbo.customers

/*USE CASE - Conditional aggregation- apply aggregate functions only on 
subsets of data that fullfill certain condition
EX- Count how money times each customer has made an order with sales greater than 30
*/

SELECT 
    --orderid,
    customerid,
   -- sales,
    /*CASE
        WHEN sales > 30 THEN 1
        ELSE 0
    END sales_flag,*/

    SUM(CASE
        WHEN sales > 30 THEN 1
        ELSE 0
       END) TotalOrdersHighSale,
       COUNT(*) As TotalOrders
FROM dbo.orders
GROUP BY customerid










