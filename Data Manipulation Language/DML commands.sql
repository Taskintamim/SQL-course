/*
1. INSERT -> It is used to add new records to a table.
#RULE: Match the number of colums and values. and i can insert multiple values.
There a 2 Method to enter data into table :
a. Manually Entry 
b.Insert using SELECT
2. UPDATE -> It is used to modify existing records in a table.
Syntax :
UPDATE table_name
SET column1 = value1, 
column2 = value2, 
WHERE <condition>; -> Always use WHERE to avoid updating all rows unintentionally.
3. DELETE -> It is used to remove records from a table.
Syntax :
DELETE FROM table_name
WHERE <condition>; -> Always use WHERE to avoid deleting all rows unintentionally.

#TRUNCATE -> Clears the whole table at once without checking or logging.
*/


--INSERT Manual Entry  --
INSERT INTO customers (id, first_name, country, score)    --Important : Columns and values must be in the same order--
VALUES
    (1, 'Tamim', 'Bangladesh', NULL),             --you can skip the columns if you insert values for every column.--
    (2, 'Siam', 'Bangladesh', 90),                --Always list columns explicity for clarity and maintainability.--
    (3, 'Mitul', 'Germany', 75);
SELECT * FROM customers

--Task_1 : Copy data from 'customers' table into 'persons' (This is a example of using INSERT with SELECT)--
INSERT INTO persons (id, first_name, birth_date, phone_number)             --Here persons is the target table --
SELECT 
    id,
    first_name,
    NULL,
    'Unknown'
FROM customers;                                          --Here customers is the source table --
SELECT * FROM persons



--UPDATE --

--Task_2 : Change the score of customer with ID 6 to 0--
UPDATE customers
SET score = 0
WHERE id = 6;
/*
SELECT * 
FROM customers
WHERE id = 6;            --Best practice to check the updated record after performing an UPDATE operation--
*/


--Task_3 : Change the score of customer with ID 10 to ) and update the country to 'Uk'--
UPDATE customers
SET score = 0,
    country = 'Uk' 
WHERE id = 10;
SELECT *
FROM customers


--Task_4 : Update all customers with a NULL score by setting their score to 0--
UPDATE customers
SET score = 0
WHERE score IS NULL;
SELECT *
FROM customers


--DELETE --

--Task_5 : Delete the customers with an ID greater than 5 --
DELETE FROM customers
WHERE id > 5;                    --Caution : Always use WHERE clause to avoid deleting all records unintentionally--
SELECT *
FROM customers
/*WHERE id > 5   --Check with SELECT before running DELETE to avoid deleting the wrong data--*/


--Task_6 : Delete all customers from the table (This is an example of using TRUNCATE)--
TRUNCATE TABLE customers;          --Caution : TRUNCATE removes all records from the table without logging individual row deletions, so use it carefully.--
SELECT *
FROM customers



