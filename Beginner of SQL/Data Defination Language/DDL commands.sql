/*
1. CREATE -> It creates a new Table on my Dataset.
2.ALTER -> It can edit my dataset from a Table.
3.DROP -> If i want to delete data from a Table .
*/

--Task_1 : Creat a new table called persons with columns : id, person_name , birth_date and phone_number--
CREATE TABLE persons (
    id INT NOT NULL,           --column name : id, INT :data type, NOT NULL : constraint -
    person_name VARCHAR(100) NOT NULL,  
    birth_date DATE,
    phone_number VARCHAR(11) NOT NULL,
    CONSTRAINT pk_persons PRIMARY KEY (id)
)
SELECT * FROM persons



--Task_2 : Add a new column called email to the persons table--
ALTER TABLE persons
ADD email VARCHAR(50) NOT NULL      --The new colums are appended at the end of table by default--
SELECT * FROM persons



--Task_3 : Remove the column phone from the persons table--
ALTER TABLE persons
DROP COLUMN phone_number
SELECT * FROM persons


---Task_4 : Delete the table persons from the database--
DROP TABLE persons
