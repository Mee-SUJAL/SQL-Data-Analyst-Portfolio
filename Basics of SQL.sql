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