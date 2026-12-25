show tables from practice;
use practice;

select * from department;
select * from employees;
select * from orders;

-- Question 1: Find all employees from Delhi

SELECT *
FROM employees
WHERE dept_id = 2;

-- Question 2: Find employees earning
-- more than 40000

SELECT *
FROM employees
WHERE salary > 70000;

-- Question 3: Calculate average salary

SELECT AVG(salary) AS average_salary
FROM employees;

-- USING MULTIPLE AGGREGATIONS --
SELECT AVG(SALARY), SUM(SALARY), MAX(SALARY), MIN(SALARY) 
FROM employees;

-- YOU CAN GIVE ALIAS ALSO WHICH WORKS AS A TEMPORARY NAME OF A COLUMN --

 SELECT AVG(SALARY) as Average, SUM(SALARY) Total_Salary, MAX(SALARY) Maximum_Salary, MIN(SALARY) Minimum_salary
FROM employees; -- You can use 'as' or you don't it your choice --

-- HAVING CLAUSE :- This clause provides you the condition on your Aggregated table --
SELECT SUM(SALARY) as Total_salary
FROM employees group by dept_id having  Total_salary>100000;  -- IT returns the total salary which is more than 100000

-- LOGICAL OPERATORS IN SQL --
-- IN Operator --
select * from employees where emp_name in ('Alice','bob','Frank','hannah');

-- NOT IN Operator -- 
select * from employees where emp_name not in ('Alice','bob','Frank','hannah'); -- It will return only the people who does not belong to the in condition


-- Or operato --
select * from employees where dept_id = 2 or emp_name= 'Bob'; -- It will return the condition which is true, will return both if they are true

-- And Operator --
select * from employees where dept_id =1 and emp_name='Alice'; -- it will only return the condition which is true 
select * from employees where dept_id =1 and emp_name='Bob'; -- here only dept_id is true 
select * from employees where dept_id =1 and dept_id=3; -- here you cannot give both same condtion

-- COMPARISON OPERATOR --
-- Q1. Write a query to display employees whose salary
-- is greater than 40000.

SELECT *
FROM employees
WHERE salary > 40000;

-- Q2. Write a query to display employees whose age
-- is less than 30.

SELECT *
FROM employees
WHERE age < 30;

-- Q3. Write a query to display employees who belong
-- to the IT department.

SELECT *
FROM employees
WHERE department = 'IT';

-- Q4. Write a query to display employees whose department
-- is not HR.

SELECT *
FROM employees
WHERE department != 'HR';

-- Q5. Write a query to display employees whose salary
-- is greater than or equal to 45000.

SELECT *
FROM employees
WHERE salary >= 45000;

-- Q6. Write a query to display employees whose age
-- is less than or equal to 25.

SELECT *
FROM employees
WHERE age <= 25;

-- SQL Basics: LIMIT and OFFSET – 10 Questions & Answers
-- 1. What is LIMIT in SQL?
-- Answer:

-- LIMIT is used to restrict the number of rows returned by a SQL query.

-- Example:


-- sql
SELECT * FROM employees
LIMIT 5;
-- Output: Returns only the first 5 records from the employees table.

-- 2. What is OFFSET in SQL?
-- Answer:

-- OFFSET is used to skip a specific number of rows before returning the remaining records.

-- Example:


-- sql
SELECT * FROM employees
LIMIT 5 OFFSET 3;
-- Output: Skips the first 3 records and returns the next 5 records.

-- 3. How do you retrieve the first 10 records from a table?
-- Answer:

-- We can use the LIMIT clause to retrieve the first 10 records.


-- sql
SELECT * FROM employees
LIMIT 10;
-- 4. How do you skip the first 5 records and retrieve the next 10 records?
-- Answer:

-- We can combine LIMIT and OFFSET.


-- sql
SELECT * FROM employees
LIMIT 10 OFFSET 5;
-- Explanation:

-- OFFSET 5 skips the first 5 records.
-- LIMIT 10 retrieves the next 10 records.
-- 5. What is the difference between LIMIT and OFFSET?
-- Answer:


-- LIMIT	OFFSET
-- Restricts the number of rows returned.	Skips a specific number of rows.
-- Controls how many rows to fetch.	Controls where to start fetching.
-- Example: LIMIT 10	Example: OFFSET 5
-- 6. How do you retrieve the second page of records using LIMIT and OFFSET?
-- Answer:

-- Assume each page contains 10 records.


-- sql
SELECT * FROM employees
LIMIT 10 OFFSET 10;
-- Explanation:

-- First page: LIMIT 10 OFFSET 0
-- Second page: LIMIT 10 OFFSET 10
-- Third page: LIMIT 10 OFFSET 20
-- 7. How do you retrieve the top 5 highest-paid employees?
-- Answer:

-- We can use ORDER BY with LIMIT.


-- sql
SELECT * FROM employees
ORDER BY salary DESC
LIMIT 5;
-- Explanation:

-- ORDER BY salary DESC sorts employees from highest to lowest salary.
-- LIMIT 5 returns the top 5 highest-paid employees.
-- 8. How do you retrieve the 5 lowest-paid employees?
-- Answer:

-- Use ORDER BY in ascending order with LIMIT.


-- sql
SELECT * FROM employees
ORDER BY salary ASC
LIMIT 5;
-- Explanation: Returns the 5 employees with the lowest salaries.

-- 9. Can we use LIMIT without OFFSET?
-- Answer:

-- Yes! OFFSET is optional. We can use LIMIT independently.


-- sql
SELECT * FROM employees
LIMIT 3;
-- Output: Returns only the first 3 records.

-- 10. How do you retrieve records starting from the 11th row and ending at the 20th row?
-- Answer:

-- We can use LIMIT 10 and OFFSET 10.


-- sql
SELECT * FROM employees
LIMIT 10 OFFSET 10;

-- GROUP BY --
-- It returns a summary of all rows based on given column --


-- Q1. Find the total number of orders placed in each city.
-- Business requirement: The company wants to identify which cities generate the highest order volume.
SELECT 
    city,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY city;

-- Q2. Find the total revenue generated by each product category.
-- Business requirement: Management wants to identify which product category generates the most revenue.

SELECT 
    category,
    SUM(amount) AS total_revenue
FROM orders
GROUP BY category;

-- Q3. Calculate the average order value for each city.
-- Business requirement: The business wants to compare customer spending across different cities.

SELECT 
    city,
    AVG(amount) AS avg_order_value
FROM orders
GROUP BY city;

-- Q4. Find the highest and lowest order amount for each product category.
-- Business requirement: The company wants to understand the price range of products in each category.

-- SQL Answer:

SELECT 
    category,
    MAX(amount) AS highest_order,
    MIN(amount) AS lowest_order
FROM orders
GROUP BY category;
-- Concept: MAX() and MIN() with GROUP BY

-- GROUP BY WITH HAVING --
-- We use HAVING clause after GROUP BY because we having returns the rows based on conditions which applied on summary of the given group by table.

-- Q5. Find customers who have placed more than one order.
-- Business requirement: The marketing team wants to identify repeat customers for loyalty campaigns.

-- SQL Answer:
SELECT 
    customer_id,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY customer_id
HAVING COUNT(order_id) > 1;
-- Concept: GROUP BY with HAVING.

-- Q6. Find the total revenue generated by each city and product category.
-- Business requirement: Management wants to compare category-wise revenue across different cities.

-- SQL Answer:
SELECT 
    city,
    category,
    SUM(amount) AS total_revenue
FROM orders
GROUP BY city, category
ORDER BY city, total_revenue DESC;
-- Concept: GROUP BY using multiple columns.

-- Q7. Find product categories where total revenue is greater than ₹100,000.
-- Business requirement: The company wants to identify high-performing product categories.

-- SQL Answer:

SELECT 
    category,
    SUM(amount) AS total_revenue
FROM orders
GROUP BY category
HAVING SUM(amount) > 100000;
-- Concept: Aggregate functions with HAVING.

-- Q8. Find customers whose average order value is greater than ₹20,000.
-- Business requirement: The company wants to identify high-value customers for premium membership offers.

-- SQL Answer.

SELECT 
    customer_id,
    AVG(amount) AS avg_order_value
FROM orders
GROUP BY customer_id
HAVING AVG(amount) > 20000;
-- Concept: AVG() with GROUP BY and HAVING.

-- NOW WE USE ABOVE CONCEPTS ON QUESTIONS AS WELL --
-- Q9. Find the top 3 cities based on total revenue.
-- Business requirement: The sales team wants to identify the three highest-revenue cities to prioritize marketing investments.

-- SQL Answer:

SELECT 
    city,
    SUM(amount) AS total_revenue
FROM orders
GROUP BY city
ORDER BY total_revenue DESC
LIMIT 3;
-- Concept: GROUP BY, ORDER BY, and LIMIT.

-- Q10. Find the top-performing product category in each city based on revenue.
-- Business requirement: The company wants to understand which product category performs best in each city to optimize inventory and marketing strategies.

-- SQL Answer:
WITH category_sales AS (
    SELECT 
        city,
        category,
        SUM(amount) AS total_revenue
    FROM orders
    GROUP BY city, category
),
ranked_sales AS (
    SELECT 
        city,
        category,
        total_revenue,
        DENSE_RANK() OVER (
            PARTITION BY city
            ORDER BY total_revenue DESC
        ) AS sales_rank
    FROM category_sales
)
SELECT 
    city,
    category,
    total_revenue
FROM ranked_sales
WHERE sales_rank = 1;
-- Concept: GROUP BY, CTE, DENSE_RANK(), and PARTITION BY.

-- ALIAS --
-- It is a used to give temporary Name to a column --


-- Question: 1 Find the Total Salary of Employees in each Department--
SELECT 
    department, SUM(salary) AS Total_Salary
FROM
    employees
GROUP BY department; 
-- Above query is using ALIAS to give temporary name to distinguish it between other columns --

-- Question: 2 Find the Total Salary by Citywise --
SELECT 
    city, SUM(salary) AS 'Total of Cities'
FROM
    employees
GROUP BY city; 

-- You can also give it in (' ') to give space between your column name --

-- UPDATE FUNCTION --

-- UPDATE modifies existing records.
-- SET specifies the columns and new values.
-- WHERE specifies which records should be updated.
-- Multiple columns can be updated in a single query.

-- Questions & Answers
-- Q1. Update Rahul's salary to 35,000.
-- Answer:


-- sql
UPDATE Employees
SET salary = 35000
WHERE emp_id = 1;

-- Q2. Change Priya's city from Mumbai to Delhi.
-- Answer:


-- sql
UPDATE Employees
SET city = 'Delhi'
WHERE emp_id = 2;
-- Q3. Increase the salary of all IT department employees by 5,000.
-- Answer:


-- sql
UPDATE Employees
SET salary = salary + 5000
WHERE department = 'IT';
-- Q4. Change the department of employee Amit from Finance to IT.
-- Answer:


-- sql
UPDATE Employees
SET department = 'IT'
WHERE emp_name = 'Amit';
-- Q5. Increase the salary of all HR employees by 10%.
-- Answer:


-- sql
UPDATE Employees
SET salary = salary * 1.10
WHERE department = 'HR';

-- Q6. Update the city to Bangalore for all employees whose salary is greater than 30,000.
-- Answer:


-- sql
UPDATE Employees
SET city = 'Bangalore'
WHERE salary > 30000;

-- Q7. Update both the salary and department of employee Karan. Set salary to 32,000 and department to Marketing.
-- Answer:


-- sql
UPDATE Employees
SET salary = 32000,
    department = 'Marketing'
WHERE emp_id = 5;

-- IMPORTANT: Always use the WHERE clause when you want to update specific records. Without it, all rows in the table will be updated.


/*
===========================================================
SQL FUNDAMENTALS: ALTER TABLE
===========================================================

Topic       : ALTER TABLE
Level       : Beginner
Questions   : 10

Description:
This practice set focuses on modifying existing table
structures using the SQL ALTER TABLE command.

Instructions:
1. Read each question carefully.
2. Write and execute the SQL query.
3. Observe how the table structure changes.
4. Use DESCRIBE table_name to verify your changes.

===========================================================
*/

-- ---------------------------------------------------------
-- QUESTION 1: ADD A NEW COLUMN
-- ---------------------------------------------------------
/*
Task:
You have an existing table named employees with the
following columns:

employee_id, employee_name, salary

Add a new column named email that can store up to
100 characters.

Objective:
Understand how to add a new column to an existing table.
*/

ALTER TABLE employees
ADD email VARCHAR(100);


-- ---------------------------------------------------------
-- QUESTION 2: ADD MULTIPLE COLUMNS
-- ---------------------------------------------------------
/*
Task:
The employees table needs additional employee information.

Add the following two columns:
1. phone_number (VARCHAR, 15 characters)
2. date_of_birth (DATE)

Objective:
Learn how to add multiple columns using ALTER TABLE.
*/

ALTER TABLE employees
ADD phone_number VARCHAR(15),
ADD date_of_birth DATE;


-- ---------------------------------------------------------
-- QUESTION 3: MODIFY AN EXISTING COLUMN
-- ---------------------------------------------------------
/*
Task:
The salary column in the employees table currently
supports DECIMAL(8,2).

Modify the salary column to DECIMAL(12,2) so that
it can store larger salary values.

Objective:
Understand how to change the data type or size
of an existing column.

Note:
The syntax below is for MySQL.
*/

ALTER TABLE employees
MODIFY COLUMN salary DECIMAL(12,2);


-- ---------------------------------------------------------
-- QUESTION 4: RENAME AN EXISTING COLUMN
-- ---------------------------------------------------------
/*
Task:
The column employee_name needs to be renamed to
full_name for better clarity.

Rename the existing column without deleting its data.

Objective:
Learn how to rename an existing column.

Note:
The syntax below is for MySQL 8.0+.
*/

ALTER TABLE employees
RENAME COLUMN employee_name TO full_name;


-- ---------------------------------------------------------
-- QUESTION 5: ADD A DEFAULT VALUE
-- ---------------------------------------------------------
/*
Task:
Add a new column named country to the employees table.

Set its default value to 'India'.

Objective:
Understand how to add a column with a DEFAULT value.
*/

ALTER TABLE employees
ADD country VARCHAR(50) DEFAULT 'India';


-- ---------------------------------------------------------
-- QUESTION 6: ADD A NOT NULL CONSTRAINT
-- ---------------------------------------------------------
/*
Task:
The email column should not accept NULL values.

Modify the email column so that every employee
must have an email address.

Objective:
Understand how to apply the NOT NULL constraint
to an existing column.

Note:
Existing NULL values must be handled before
applying this constraint.
*/

ALTER TABLE employees
MODIFY COLUMN email VARCHAR(100) NOT NULL;


-- ---------------------------------------------------------
-- QUESTION 7: ADD A UNIQUE CONSTRAINT
-- ---------------------------------------------------------
/*
Task:
Every employee must have a unique email address.

Add a UNIQUE constraint to the email column.

Objective:
Understand how to enforce uniqueness in a column.
*/

ALTER TABLE employees
ADD CONSTRAINT unique_employee_email UNIQUE (email);


-- ---------------------------------------------------------
-- QUESTION 8: DROP AN EXISTING COLUMN
-- ---------------------------------------------------------
/*
Task:
The phone_number column is no longer required
in the employees table.

Remove the phone_number column permanently.

Objective:
Understand how to delete an existing column
using ALTER TABLE.

Warning:
Dropping a column also removes the data stored in it.
*/

ALTER TABLE employees
DROP COLUMN phone_number;


-- ---------------------------------------------------------
-- QUESTION 9: RENAME AN EXISTING TABLE
-- ---------------------------------------------------------
/*
Task:
The employees table needs to be renamed to
company_employees.

Rename the table without recreating it.

Objective:
Learn how to change the name of an existing table.
*/

ALTER TABLE employees
RENAME TO company_employees;


-- ---------------------------------------------------------
-- QUESTION 10: ADD A CHECK CONSTRAINT
-- ---------------------------------------------------------
/*
Task:
The salary of an employee must always be greater
than zero.

Add a CHECK constraint to ensure that the salary
column only accepts positive values.

Objective:
Understand how CHECK constraints enforce
data validation rules.

Note:
This example uses MySQL 8.0.16+.
*/

ALTER TABLE company_employees
ADD CONSTRAINT check_positive_salary CHECK (salary > 0);


-- ---------------------------------------------------------
-- END OF ALTER TABLE PRACTICE
-- ---------------------------------------------------------

-- =====================================================
-- SQL DELETE COMMAND - PRACTICE QUESTIONS
-- =====================================================


-- Q1. Delete an employee whose EmployeeID is 105.
-- Explanation: The DELETE command removes the employee
-- whose EmployeeID matches the specified value.

DELETE FROM Employees
WHERE EmployeeID = 105;


-- Q2. Delete all employees working in the IT department.
-- Explanation: The WHERE clause filters employees
-- belonging to the IT department.

DELETE FROM Employees
WHERE Department = 'IT';


-- Q3. Delete employees whose salary is below 25000.
-- Explanation: The less-than (<) operator identifies
-- employees earning less than 25000.

DELETE FROM Employees
WHERE Salary < 25000;


-- Q4. Delete employees who belong to the city of Mumbai.
-- Explanation: Deletes all employee records where
-- the City column contains Mumbai.

DELETE FROM Employees
WHERE City = 'Mumbai';


-- Q5. Delete employees whose age is greater than 60.
-- Explanation: The greater-than (>) operator selects
-- employees whose age exceeds 60.

DELETE FROM Employees
WHERE Age > 60;


-- Q6. Delete employees who have not received any commission.
-- Explanation: IS NULL checks for missing commission
-- values in the Commission column.

DELETE FROM Employees
WHERE Commission IS NULL;


-- Q7. Delete employees whose salary is between 30000 and 50000.
-- Explanation: The BETWEEN operator selects employees
-- whose salary falls within the specified range,
-- including both boundary values.

DELETE FROM Employees
WHERE Salary BETWEEN 30000 AND 50000;


-- Q8. Delete employees working in either HR or Finance.
-- Explanation: The IN operator checks whether the
-- Department value matches any value in the given list.

DELETE FROM Employees
WHERE Department IN ('HR', 'Finance');


-- Q9. Delete employees whose names start with the letter 'S'.
-- Explanation: The LIKE operator with 'S%' matches
-- employee names beginning with the letter S.

DELETE FROM Employees
WHERE EmployeeName LIKE 'S%';


-- Q10. Delete employees who belong to the Sales department
-- and have a salary greater than 40000.
-- Explanation: The AND operator ensures that both
-- conditions must be satisfied before deleting a record.

DELETE FROM Employees
WHERE Department = 'Sales'
AND Salary > 40000;


-- =====================================================
-- END OF SQL DELETE COMMAND PRACTICE QUESTIONS
-- =====================================================
