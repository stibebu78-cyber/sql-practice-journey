

/* create dbo.orders*/

SELECT *
INTO #orders
FROM dbo.orders

SELECT *
FROM dbo.#orders

DELETE #orders
WHERE orderstatus = 'Delivered'

SELECT *
FROM dbo.#orders

/*how to store it permanently in db*/

SELECT *
INTO dbo.ordersTest
FROM dbo.#orders

/*TEMP TABLE USE CASES
 1) intermediate results
*/