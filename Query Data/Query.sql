/*
SELECT *  -> Retrives all columns from the specified table.
FROM -> Tells SQL where to find my Data .
WHERE -> Filters the data based on a specified conditions.
ORDER BY -> Sorts the data in ascending or descending order.(but default is ascending order).
GROUP BY -> Aggregate my Data (combine the ros with the same value).
DISTINCT -> Removes duplicate values from the result set(each value appears only once).
HAVING -> Filters the data based on a specified conditions after the aggregation(It can be only with GROUP BY clause).  
TOP -> Limit my Data (restrict the number of rows returned by the query).
Exectution Order of SQL Statements:
1. FROM
2. WHERE
3. GROUP BY
4. HAVING
5. SELECT
6. ORDER BY
7.TOP
*/  
-- "USE DatabaseName" -> This command is used to select the database you want to work with.Otherwise my Query won't work.--


--Retrieve All the Customer Data--
SELECT *
FROM Customers
--Retrive All the Order Data--
SELECT *
FROM Orders

--Task_1: Retrive each customer's name, country and score--
SELECT
    first_name,
    country,
    score         --No comma after the last column--
FROM Customers



--Task_2: Retrive customers with a score not equal to 0--
SELECT *
FROM Customers
WHERE score != 0 --WHERE "Condtion"--



--Task_3: Retrive customers from Germany--
SELECT *
    first_name,
        country
FROM Customers
WHERE Country = 'Germany'



--Task_4: Retrive all customers and sort the result by the highest score first--
SELECT *
FROM Customers
ORDER BY score DESC             --DESC -> Descending Order--



--Task_5: Retrive all customers and sort the result by the lowest score first--
SELECT *
FROM Customers
ORDER BY score ASC              --ASC -> Ascending Order--



--Task_6: Retrive all customers and sort the result by country and then by the highest score (Nested ORDER BY)--
SELECT *
FROM Customers
ORDER BY country ASC, score DESC --Column "ORDER BY" is crutial as sorting is sequential--



--Task_7: Find the total score for each country--
SELECT 
    country, 
    SUM(score) AS total_score  --AS -> Alias (shorthand name to a column or table in a query)--
FROM Customers
GROUP BY country, first_name   --GROUP BY  Rule-> All columns in the SELECT clause must be either aggregated or included in the GROUP BY .--


--Task_8: Find the total score and total number of customers for each country--
SELECT 
    country, 
    SUM(score) AS total_score,
    COUNT(id) AS total_customers
FROM Customers
GROUP BY country


--Task_9: Find the average score for each country considering only customers with a score not equal to 0 and return only those countries with an average score greater than 430--
SELECT 
    country,
    AVG(score) AS average_score
FROM Customers
WHERE score != 0
GROUP BY country
HAVING AVG(score) > 430


--Task_10: Return unique list of all countries--
SELECT DISTINCT country     --Dont use DISTINCT unless it's necessary as it can slow down the query --
FROM Customers



--Task_11: Retrive only 3 customers with the Highest Scores--
SELECT TOP 3 *
FROM Customers
ORDER BY score DESC



--Task_12: Get the two most recent orders--
SELECT TOP 2 *
FROM Orders
ORDER BY order_date DESC

/* Cool SQL Techniqques
1.Multi-Qqueries -> You can write multiple queries in a single SQL statement and separate them with a semicolon (;). This allows you to retrieve data from multiple tables or perform different operations in one go.
Example:
SELECT * FROM Customers;
SELECT * FROM Orders;
2. Static(Fixed) Values ->I can give my own Data , not from the database.
Example:
SELECT 
id,
first_name,
Tamim AS customer_name,
FROM Customers;
*/

