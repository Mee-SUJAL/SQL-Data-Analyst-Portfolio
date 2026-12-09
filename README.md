## 📘 SQL Basics – Complete Beginner's Guide

### Welcome to my SQL Basics repository! 🚀

This repository contains my SQL learning journey, covering fundamental SQL concepts, commands, queries, and practical examples.

My goal is to build a strong foundation in SQL and develop practical database management and data analysis skills.

📌 What is SQL?

SQL (Structured Query Language) is a standard programming language used to communicate with relational databases. It helps users store, retrieve, manipulate, and manage structured data.

SQL is widely used by:

Data Analysts
Business Analysts
Database Administrators
Data Engineers
SQL Developers
📚 Topics Covered
1. Introduction to SQL
What is SQL?
What is a Database?
DBMS vs RDBMS
Tables, Rows, and Columns
Primary Key and Foreign Key
2. Types of SQL Commands
Category	Commands	Description
DDL	CREATE, ALTER, DROP, TRUNCATE	Defines database structure
DML	INSERT, UPDATE, DELETE	Modifies table data
DQL	SELECT	Retrieves data
DCL	GRANT, REVOKE	Controls permissions
TCL	COMMIT, ROLLBACK, SAVEPOINT	Manages transactions
3. Basic SQL Queries
SELECT
SELECT DISTINCT
WHERE
ORDER BY
LIMIT
AS (Aliases)
4. SQL Operators
Arithmetic Operators
Comparison Operators
Logical Operators (AND, OR, NOT)
BETWEEN
IN
LIKE
IS NULL
IS NOT NULL
5. Aggregate Functions
COUNT()
SUM()
AVG()
MIN()
MAX()
6. SQL Clauses
GROUP BY
HAVING
ORDER BY
WHERE
7. SQL Joins
INNER JOIN
LEFT JOIN
RIGHT JOIN
FULL OUTER JOIN
CROSS JOIN
SELF JOIN
8. SQL Functions

String Functions

UPPER()
LOWER()
CONCAT()
LENGTH()
SUBSTRING()
TRIM()

Date Functions

CURRENT_DATE
NOW()
YEAR()
MONTH()
DATEDIFF()

Numeric Functions

ROUND()
CEIL()
FLOOR()
ABS()
9. Subqueries
Single Row Subqueries
Multiple Row Subqueries
Nested Subqueries
Correlated Subqueries
Subqueries with SELECT, FROM, and WHERE
10. Advanced SQL Concepts
Common Table Expressions (CTEs)
CASE WHEN
UNION and UNION ALL
EXISTS and NOT EXISTS
Window Functions
ROW_NUMBER()
RANK()
DENSE_RANK()
LEAD() and LAG()
PARTITION BY
💻 Basic SQL Examples
1. Create a Table
sql
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    department VARCHAR(50),
    salary DECIMAL(10,2)
);

2. Insert Records
sql
INSERT INTO Employees
(employee_id, employee_name, department, salary)
VALUES
(1, 'Rahul', 'IT', 50000),
(2, 'Priya', 'HR', 45000),
(3, 'Amit', 'Finance', 60000);

3. Retrieve All Records
sql
SELECT *
FROM Employees;

4. Filter Records
sql
SELECT *
FROM Employees
WHERE salary > 45000;

5. Calculate Average Salary
sql
SELECT AVG(salary) AS average_salary
FROM Employees;

6. Department-Wise Average Salary
sql
SELECT
    department,
    AVG(salary) AS average_salary
FROM Employees
GROUP BY department;

7. Sort Employees by Salary
sql
SELECT *
FROM Employees
ORDER BY salary DESC;

🎯 Learning Objectives

Through this repository, I aim to:

Understand relational database concepts.
Write SQL queries efficiently.
Retrieve and filter data.
Perform aggregations and calculations.
Combine data using different joins.
Understand subqueries and window functions.
Solve real-world business problems.
Develop analytical and problem-solving skills.
🛠️ Tools & Technologies
SQL
MySQL
PostgreSQL
SQL Server
VS Code
Git & GitHub

Note: SQL syntax may vary slightly between database management systems.

📂 Repository Structure
text
SQL-Basics/
│
├── 01_Introduction_to_SQL/
├── 02_SQL_Commands/
├── 03_SELECT_Queries/
├── 04_SQL_Operators/
├── 05_Aggregate_Functions/
├── 06_SQL_Clauses/
├── 07_SQL_Joins/
├── 08_SQL_Functions/
├── 09_Subqueries/
├── 10_Advanced_SQL/
│
└── README.md

📈 Learning Journey

This repository represents my continuous learning journey in SQL, starting from basic queries and progressing towards advanced SQL concepts.

I will keep updating this repository with new concepts, practical examples, exercises, and real-world SQL projects as I progress.

🤝 Contributions

Suggestions, feedback, and improvements are always welcome!

If you find this repository helpful, don't forget to give it a ⭐.

🚀 Happy Learning & Happy Querying!

Keep Learning | Keep Practicing | Keep Growing
