
/*STRING FUNCTIONS */
/*1) CONCAT
EX- concatinate first name and country in one column
*/

SELECT 
first_name,
country,
CONCAT(first_name, ' ',' ',country) As name_country
FROM dbo.customers

-- 2) LOWER-Convert all characters upper case
-- Convert the first name to lower case

SELECT 
first_name,
LOWER (first_name) As lower_name
FROM dbo.customers

-- 3) UPPER 
SELECT
first_name,
UPPER(first_name) As upper_name,
LOWER(first_name) As lower_name
FROM dbo.customers

/* 4) TRIM- remove leading and trailing spaces
ex- find customers whose name contain leading and trailing spaces

A) first lets check which first name has leading or trailing space.

4 different ways to know start with WHERE
*/
SELECT 
first_name,
LEN(first_name) len_name,
LEN(TRIM(first_name)) len_trim_name,
LEN(first_name) - LEN(TRIM(first_name)) len_diff,
TRIM(first_name) trim_name
FROM dbo.customers
WHERE LEN(TRIM(first_name)) != LEN(first_name)
--WHERE first_name != TRIM(first_name)

/*5) REPLACE - Replace a specific character with a new character
EX1 - REMOVE '-' FROM A PHONE NUMBER FROM A STATIC VALUE
*/

SELECT

'12-43-56' AS phone,
REPLACE( '123-456-789', '-', '') As clean_phone


/*EX2- Replace file extension from text to csv*/
SELECT
'report.txt' As file_name,
REPLACE('report.txt', '.txt', '.csv') As new_file_name


/*b) CALCULAT - LEN- Calculates how money caracters in one vale*/

SELECT 
first_name,
LEN(first_name) As first_name_leng,
TRIM(first_name) As clean_name,
LEN(TRIM(first_name)) As trim_first_n_len
FROM customers


