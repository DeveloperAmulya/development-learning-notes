1. SQL Introduction
SQL (Structured Query Language) is a standard language used to communicate with relational database management systems such as PostgreSQL.

SQL is used to:
- Create databases and tables.
- Insert new records.
- Retrieve existing records.
- Update existing records.
- Delete records.
- Manage database structures.
- Control database access and transactions.
Categories of SQL Commands
Category	    Full Form	                    Commands	                        Purpose
DDL	            Data Definition Language	    CREATE, ALTER, DROP, TRUNCATE	    Defines database structure
DML         	Data Manipulation Language	    INSERT, UPDATE, DELETE	            Modifies table data
DQL	            Data Query Language	            SELECT	                            Retrieves data
DCL	            Data Control Language	        GRANT, REVOKE	                    Manages permissions
TCL	            Transaction Control Language	COMMIT, ROLLBACK, SAVEPOINT	        Manages transactions

Example:
SELECT * FROM customers;

This retrieves all columns and records from the customers table.

Backend use case: SQL is used by backend applications built with Python, FastAPI, Django, and other frameworks to communicate with PostgreSQL databases.

2. CREATE DATABASE
Definition: The CREATE DATABASE command is used to create a new database in PostgreSQL.

Syntax:
CREATE DATABASE database_name;

Example:
CREATE DATABASE employee_management_db;

Verify databases:
SELECT datname
FROM pg_database;

Important points:
- Database names must be unique within the PostgreSQL server.
- You need appropriate privileges to create databases.
- PostgreSQL does not support CREATE DATABASE inside a transaction block.
Backend use case: Creating separate databases for E-Commerce, Banking, or Hospital Management applications.

3. CREATE TABLE
Definition: The CREATE TABLE command creates a new table with specified columns and data types.

Syntax:
CREATE TABLE table_name (
    column1 datatype,
    column2 datatype,
    column3 datatype
);


Example:
CREATE TABLE employees (
    employee_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    salary NUMERIC(10,2),
    joining_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);


Important constraints:
Constraint	Purpose
PRIMARY KEY	Uniquely identifies each record
FOREIGN KEY	Establishes a relationship between tables
NOT NULL	Prevents NULL values
UNIQUE	Prevents duplicate values
CHECK	Validates a condition
DEFAULT	Provides a default value

Backend use case: Creating database tables to store employee, customer, product, and order information.

4. INSERT INTO
Definition: The INSERT INTO command is used to add new records to a table.
Insert a single record
INSERT INTO employees
(employee_name, email, salary, joining_date)
VALUES
('Rahul', 'rahul@gmail.com', 50000.00, '2025-01-10');


Insert multiple records
INSERT INTO employees
(employee_name, email, salary, joining_date)
VALUES
('Priya', 'priya@gmail.com', 60000.00, '2025-02-15'),
('Arjun', 'arjun@gmail.com', 55000.00, '2025-03-20'),
('Sneha', 'sneha@gmail.com', 65000.00, '2025-04-10');


Insert using SELECT
You can also insert records based on the result of another query.
INSERT INTO archived_customers
SELECT *
FROM customers
WHERE city = 'Hyderabad';


This requires the source and target columns to have compatible structures.

Backend use case: Registering a new customer or creating a new order from an API request.

5. SELECT
Definition: The SELECT command retrieves data from one or more database tables.
Retrieve all columns
SELECT *
FROM customers;


Retrieve specific columns
SELECT first_name, last_name, email
FROM customers;


Retrieve one column
SELECT email
FROM customers;


Retrieve multiple columns
SELECT
    customer_id,
    first_name,
    last_name,
    email,
    city
FROM customers;

Important: Selecting only the required columns is generally better than using SELECT * in production application queries. It reduces unnecessary data retrieval.

Backend use case: Displaying customer profiles, product details, and order information in API responses.

6. WHERE
Definition: The WHERE clause filters records based on specified conditions.

Syntax:
SELECT column_names
FROM table_name
WHERE condition;


Common WHERE operators
Operator	                    Purpose	                    Example
=	                            Equal to	                price = 1000

!= or                           Not equal to                price != 1000 |
>                               Greater than                price > 1000 
<                               Less than                   price < 1000 
>=                              Greater than or equal       price >= 1000 

AND stock_quantity > 10| | 
OR | Either condition true |city = 'Hyderabad' OR city = 'Mumbai'| | 
IN | Matches a list of values |city IN ('Hyderabad','Mumbai')| | 
BETWEEN | Matches a range |price BETWEEN 1000 AND 5000| | 
LIKE | Pattern matching |first_name LIKE 'A%'| | 
IS NULL | Checks NULL |phone IS NULL` |

Examples
Find customers from Hyderabad:
SELECT *
FROM customers
WHERE city = 'Hyderabad';


Find products priced above 10,000:
SELECT *
FROM products
WHERE price > 10000;


Find pending or processing orders:
SELECT *
FROM orders
WHERE order_status IN ('Pending', 'Processing');


Find products within a price range:
SELECT *
FROM products
WHERE price BETWEEN 1000 AND 10000;


Find names starting with A:
SELECT *
FROM customers
WHERE first_name LIKE 'A%';


Find customers without a phone number:
SELECT *
FROM customers
WHERE phone IS NULL;


Backend use case: Filtering products by category, price, availability, or customer location.

7. UPDATE
Definition: The UPDATE command modifies existing records in a table.

Syntax:
UPDATE table_name
SET column_name = value
WHERE condition;


Update a single column
UPDATE customers
SET city = 'Hyderabad'
WHERE customer_id = 1;


Update multiple columns
UPDATE products
SET price = 60000,
    stock_quantity = 50
WHERE product_id = 1;


Update records using a condition
UPDATE products
SET is_active = FALSE
WHERE stock_quantity = 0;
```DIL0

If you execute UPDATE without a WHERE clause, all rows in the table will be updated.

```sql
UPDATE products
SET is_active = FALSE;


Backend use case: Updating customer profiles, product prices, inventory, and order statuses.

8. DELETE
Definition: The DELETE command removes selected records from a table.

Syntax:
DELETE FROM table_name
WHERE condition;


Delete a specific record
DELETE FROM employees
WHERE employee_id = 1;


Delete records based on a condition
DELETE FROM customers
WHERE city = 'Hyderabad';


Delete all records
DELETE FROM employees;


This removes all rows but keeps the table structure.

Important points:
- DELETE supports WHERE conditions.
- DELETE can remove selected or all rows.
- DELETE can be rolled back when used within an appropriate PostgreSQL transaction.
Backend use case: Removing unwanted records or implementing account deletion workflows.

9. ALTER TABLE
Definition: The ALTER TABLE command modifies the structure of an existing table.
A. Add a column
ALTER TABLE employees
ADD COLUMN phone VARCHAR(20);


B. Drop a column
ALTER TABLE employees
DROP COLUMN phone;


C. Rename a column
ALTER TABLE employees
RENAME COLUMN employee_name TO full_name;


D. Change a column data type
ALTER TABLE employees
ALTER COLUMN salary TYPE NUMERIC(12,2);


E. Set a default value
ALTER TABLE employees
ALTER COLUMN is_active SET DEFAULT TRUE;


F. Rename a table
ALTER TABLE employees
RENAME TO company_employees;


Backend use case: Updating database schemas when application requirements change. Django migrations and Alembic migrations help manage such schema changes.

10. DROP and TRUNCATE
These commands are important because they affect database objects and data differently.
A. DROP TABLE
Removes the table structure and its data.
DROP TABLE employees;


B. TRUNCATE TABLE
Removes all rows while keeping the table structure.
TRUNCATE TABLE employees;


Reset identity sequences:
TRUNCATE TABLE employees RESTART IDENTITY;


                        DELETE                                  TRUNCATE                         DROP
Feature	                DELETE	                                TRUNCATE	                     DROP
Removes rows	        Yes	                                    Yes	                             Removes table with data
Keeps table structure	Yes	                                    Yes	                             No
Supports WHERE	        Yes	                                    No	                             No
Can remove all rows	    Yes	                                    Yes	                             Table is removed
Resets identity	        No automatic reset	                    Optional	                     Table removed
Rollback support	    Yes	                                    Yes	                             Yes, in PostgreSQL transactions

Important PostgreSQL points:
- TRUNCATE can affect referencing foreign keys; CASCADE may be required.
- RESTART IDENTITY resets owned sequences.
- These commands should be used carefully in production environments.
Backend use case:
- DELETE: Remove selected records.
- TRUNCATE: Clear staging or temporary data.
- DROP: Remove an obsolete table.

11. DISTINCT
Definition: The DISTINCT keyword removes duplicate rows from the query result.
Retrieve unique cities
SELECT DISTINCT city
FROM customers;


Retrieve unique categories
SELECT DISTINCT category
FROM products;


Retrieve unique combinations of multiple columns
SELECT DISTINCT city, state
FROM customers;


Important point:

When multiple columns are specified, DISTINCT returns unique combinations of those columns.

PostgreSQL also supports DISTINCT ON, which selects one row per group based on an ordering.

Example:
SELECT DISTINCT ON (customer_id)
    customer_id,
    order_id,
    order_date
FROM orders
ORDER BY customer_id, order_date DESC;


This retrieves the latest order for each customer, based on the supplied ordering.

Backend use case: Displaying unique product categories, locations, or other filter options.

12. ORDER BY
Definition: The ORDER BY clause sorts query results in ascending or descending order.
Ascending order
SELECT *
FROM products
ORDER BY price ASC;


Lowest price to highest price.
Descending order
SELECT *
FROM products
ORDER BY price DESC;


Highest price to lowest price.
Multiple-column sorting
SELECT *
FROM customers
ORDER BY city ASC, first_name ASC;


Sort using multiple directions
SELECT *
FROM products
ORDER BY category ASC, price DESC;


Important points:
- ASC means ascending order.
- DESC means descending order.
- ASC is the default.
- NULL ordering can be controlled with NULLS FIRST or NULLS LAST.
Example:
SELECT *
FROM products
ORDER BY price DESC NULLS LAST;


Backend use case: Sorting products by price, customers by name, or orders by creation date.

13. LIMIT and OFFSET
LIMIT
Definition: LIMIT restricts the number of rows returned by a query.

Example:
SELECT *
FROM products
LIMIT 10;


Returns a maximum of 10 records.
OFFSET
Definition: OFFSET skips a specified number of rows before returning results.

Example:
SELECT *
FROM customers
ORDER BY customer_id
OFFSET 10;


Skips the first 10 records.
LIMIT + OFFSET
SELECT *
FROM customers
ORDER BY customer_id
LIMIT 10 OFFSET 0;


Returns the first 10 records.
SELECT *
FROM customers
ORDER BY customer_id
LIMIT 10 OFFSET 10;


Skips the first 10 records and returns the next 10.
Pagination calculation
The formula is:
\[
\text{OFFSET} = (\text{Page Number} - 1) \times \text{Page Size}
\]

Example: Page 3 with 10 records per page:
\[
(3-1)\times10=20
\]

SELECT *
FROM customers
ORDER BY customer_id
LIMIT 10 OFFSET 20;


Pagination example
Page	LIMIT	OFFSET
1	10	0
2	10	10
3	10	20
4	10	30
5	10	40

Backend API example:
GET /api/customers?page=2&limit=10


Python calculation:
page = 2limit = 10offset = (page - 1) * limit



SQL:
SELECT *
FROM customers
ORDER BY customer_id
LIMIT 10 OFFSET 10;


Important points:
- Always use ORDER BY for predictable pagination.
- Large OFFSET values can become inefficient because PostgreSQL still has to process skipped rows.
- For large datasets, consider keyset pagination using an indexed column.

14. Important SQL Interview Questions and Answers
These questions are based on your 13 Day 2 topics.
Basic Level
Q1. What is SQL?

SQL stands for Structured Query Language. It is used to create, retrieve, modify, and manage data in relational databases.

Q2. What are the different types of SQL commands?

The main categories are DDL, DML, DQL, DCL, and TCL.

Q3. What is the difference between DDL and DML?

DDL manages database structures, such as tables and schemas. DML manages the data stored inside tables.

Q4. What is the purpose of CREATE DATABASE?

It creates a new database in PostgreSQL.

Q5. What is the purpose of CREATE TABLE?

It creates a table with specified columns, data types, and constraints.

Q6. What is the difference between single-row and multi-row INSERT?

Single-row INSERT adds one record, whereas multi-row INSERT adds multiple records in one statement.

Q7. What is the purpose of SELECT?

SELECT retrieves data from one or more database tables.

Q8. What is the purpose of WHERE?

WHERE filters records based on specified conditions.
Intermediate Level
Q9. What is the difference between WHERE and HAVING?

WHERE filters rows before grouping. HAVING filters groups after GROUP BY. HAVING is a related SQL topic that we will cover in a later lesson.

Q10. What happens if UPDATE is executed without WHERE?

All rows in the target table are updated.

Q11. What happens if DELETE is executed without WHERE?

All rows in the target table are deleted, but the table structure remains.

Q12. What is the difference between DELETE and TRUNCATE?

DELETE removes selected or all rows and supports WHERE. TRUNCATE removes all rows without row-by-row filtering and can reset identity sequences.

Q13. What is the difference between TRUNCATE and DROP?

TRUNCATE removes table data but keeps the table. DROP removes the table itself, including its structure.

Q14. What is ALTER TABLE?

ALTER TABLE modifies an existing table's structure, such as adding, dropping, or renaming columns.

Q15. What is DISTINCT?

DISTINCT removes duplicate rows from the query result.

Q16. What is the difference between ORDER BY ASC and DESC?

ASC sorts from lowest to highest (or A to Z). DESC sorts from highest to lowest (or Z to A).
Advanced / 3–4 Years Experience
Q17. Why should we avoid SELECT * in production queries?

It retrieves all columns, including columns the application may not need. Selecting only required columns reduces unnecessary data transfer and can improve query efficiency.

Q18. What is the difference between LIKE and ILIKE in PostgreSQL?

LIKE performs case-sensitive pattern matching, whereas ILIKE performs case-insensitive pattern matching.

Example:
SELECT *
FROM customers
WHERE first_name ILIKE 'a%';


Q19. How do you retrieve the five most expensive products?
SELECT *
FROM products
ORDER BY price DESC
LIMIT 5;


Q20. How do you retrieve customers from Hyderabad and Bangalore?
SELECT *
FROM customers
WHERE city IN ('Hyderabad', 'Bangalore');


Q21. How do you update multiple columns in a single query?
UPDATE products
SET price = 2500,
    stock_quantity = 100
WHERE product_id = 1;


Q22. How do you implement pagination in PostgreSQL?

Use LIMIT and OFFSET with a deterministic ORDER BY clause.
SELECT *
FROM customers
ORDER BY customer_id
LIMIT 10 OFFSET 20;


Q23. What is the difference between OFFSET pagination and keyset pagination?

OFFSET pagination skips a specified number of rows. Keyset pagination uses a cursor value, such as the last retrieved ID, to fetch the next set of records. Keyset pagination is often more efficient for large datasets.

Q24. How do you safely execute UPDATE or DELETE operations in production?

I validate the target records, use appropriate WHERE conditions, apply transactions where appropriate, and verify the affected row count. For critical operations, I also consider backups, audit logs, and rollback procedures.

Q25. Why is ORDER BY important when using LIMIT?

Without ORDER BY, PostgreSQL does not guarantee which rows will be returned. ORDER BY makes the result predictable and supports reliable pagination.

15. Quick Revision Cheat Sheet
Requirement	SQL Command
Create database	CREATE DATABASE
Create table	CREATE TABLE
Insert records	INSERT INTO
Retrieve records	SELECT
Filter records	WHERE
Modify records	UPDATE
Remove selected records	DELETE
Modify table structure	ALTER TABLE
Remove all table records	TRUNCATE
Remove table structure	DROP TABLE
Retrieve unique values	DISTINCT
Sort records	ORDER BY
Restrict returned rows	LIMIT
Skip returned rows	OFFSET


16. Day 2 Practical Coding Assignments
Use your existing backend_practice_db and its five tables.
No.	Practical Assignment	Concepts
1	Retrieve all customer records	SELECT
2	Display customer name, email, and city	SELECT columns
3	Find customers from Hyderabad	WHERE
4	Find products priced above ₹10,000	WHERE
5	Find products with stock greater than 50	WHERE
6	Find orders with Pending or Processing status	IN
7	Find products priced between ₹1,000 and ₹10,000	BETWEEN
8	Find customer names starting with A	LIKE
9	Update one product's price	UPDATE
10	Update multiple product columns	UPDATE
11	Retrieve unique customer cities	DISTINCT
12	Retrieve the 10 most expensive products	ORDER BY, LIMIT
13	Retrieve the 10 cheapest products	ORDER BY, LIMIT
14	Retrieve the second page of customers	LIMIT, OFFSET
15	Add a new column to a practice table	ALTER TABLE

For DELETE, TRUNCATE, and DROP, create a separate temporary practice table rather than modifying your 25,500-record E-Commerce dataset.