/*
WHERE Operator -> There are 5 operator in Here  
    1. Comparison Operator -> (<, >, <=, >=, =, !=)
    2. Logical Operator -> (AND, OR, NOT)
    3. Range Operator -> (BETWEEN)
    4. Membership Operator -> (IN, NOT IN)
    5. Search Operator -> (LIKE)
*/  

/* 
    Comparison Operator  -> It compare 2 things!
    condition  : Expression1 <operator> Expression2
    Exammple :
    Column1 = column2
    column1 = Value
    Function = Value
    Expression = Value
    Subquery = Value    -> (This is a Advance Condition)
 */

                                            -- In Details Comparison Operator --

--1. = -> checks if two values are equal --
--task_1 : Retrive  all customers from Germany --                                                
    SELECT * 
    FROM Customers 
    WHERE Country = 'Germany'    -- Write  as like in the Database -- 



--2. <> / != -> checks if two values are not equal --
--task_2 : Retrive  all customers who are not from Germany --
    SELECT * 
    FROM Customers 
    WHERE Country != 'Germany'    



--3. > -> checks if a value is greater than another value --  
--task_3 : Retrive  all customers with a score  greater than 500 --
    SELECT * 
    FROM Customers 
    WHERE score > 500



--4. >= -> checks if a value is greater than or equal to another value --      
--task_4 : Retrive  all customers with a score  of 500 or more --
    SELECT * 
    FROM Customers 
    WHERE score >= 500



--5. < -> checks if a value is less than another value --
--task_5 : Retrive  all customers with a score  less than 500 --
    SELECT * 
    FROM Customers 
    WHERE score < 500  



--6. <= -> checks if a value is less than or equal to another value --
--task_6 : Retrive  all customers with a score  of 500 or less -- 
    SELECT * 
    FROM Customers 
    WHERE score <= 500  



                                            -- In Details Logical Operator --
--1. AND -> All conditions must be true --
--task_7 : Retrive  all customers who are from the USA AND  have a score greater than 500 --
    SELECT * 
    FROM Customers 
    WHERE Country = 'USA' AND score > 500   -- It combine 2 or more conditions--



--2. OR -> At least one condition must be true --
--task_8 : Retrive  all customers who are either from the USA OR have a score greater than 500 --
    SELECT * 
    FROM Customers 
    WHERE Country = 'USA' OR score > 500



--3. NOT -> (Reverse) Exclude matching values --
--task_9 : Retrive  all customers with a score NOT less than 500 --
    SELECT * 
    FROM Customers  
    WHERE NOT score < 500



                                                -- In Details Range Operator --
--1. BETWEEN -> checks if a value is within a range --
--task_10 : Retrive  all customers whose score falls in the range between 100 and 500 --
    SELECT * 
    FROM Customers 
    WHERE score BETWEEN 100 AND 500

    --another way to solve this task--
    SELECT * 
    FROM Customers 
    WHERE score >= 100 AND score <= 500    -- TIP: Explicit comparisons clearly show that botw boundaries are included --



                                                -- IN Details Membership Operator--
--1. IN -> checks if a value exxists in a list --
--task_11 : Retrive all customers from either Germany or USA --
    SELECT * 
    FROM Customers 
    WHERE Country IN ('Germany', 'USA')   -- Use IN insteead of OR for multiple values in the same column to simplify SQL --


--2. NOT IN -> checks if a value does not exist in a list --



                                            --In Details Search Operator--
--1. LIKE -> search for a pattern in text--
--task_12 : Find all customers whose first name starts with 'M' --
    SELECT * 
    FROM Customers 
    WHERE first_name LIKE 'M%'   -- % -> anything --



--task_13 : Find all customers whose first name ends with 'n' --
    SELECT * 
    FROM Customers 
    WHERE first_name LIKE '%n'   



--task_14 : Find all customers whose first name contains 'r' --
    SELECT * 
    FROM Customers 
    WHERE first_name LIKE '%r%'



--task_15 : Find all customers whose first name has 'r' in the third position --
    SELECT * 
    FROM Customers 
    WHERE first_name LIKE '__r%'   -- _ -> Exact one character  --