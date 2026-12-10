-- SUBQUERY QUESTIONS --
-- ECOMMERCE SUBQUERY TABLE USED --

-- Above-Average Departmental Compensation (WHERE Scalar Subquery)
-- Using the Employees table, write a query to retrieve the employee_id, employee_name, department, and salary of all employees who earn strictly more
-- than the average salary of the 'Sales' department
 
 SELECT 
    *
FROM
    employees
WHERE
    salary > (SELECT 
            AVG(salary)
        FROM
            employees
        WHERE
            department = 'Sales');
 
 -- Category-Filtered Product Catalog (WHERE Multi-Row IN Subquery)
-- Using Products and Categories, write a query to display the product_id, product_name, price, and stock_quantity of all products that
-- belong to either the 'Electronics' or 'Laptops' category
 
 SELECT 
    product_id, product_name, price, stock_quantity
FROM
    products
WHERE
    category_id IN (SELECT 
            category_id
        FROM
            categories
        WHERE
            category_name = 'Electronics'
                OR category_name = 'laptops'); 
 
 -- Unassigned Staff Audit (WHERE Multi-Row NOT IN Subquery)
-- Using Employees and Orders, write a query to identify the employee_id, employee_name, department, and city of all
-- employees who have never handled any order
 
 SELECT 
    employee_id, employee_name, department, city
FROM
    employees
WHERE
    employee_id NOT IN (SELECT 
            employee_id
        FROM
            orders);
 
 -- Refunded Order Reconciliation (WHERE IN Subquery)
-- Using Orders and Payments, write a query to retrieve the order_id, customer_id, order_date, order_status, and total_amount for all 
-- orders that have a 'Refunded' payment status.

SELECT 
    order_id,
    customer_id,
    order_date,
    order_status,
    total_amount
FROM
    orders
WHERE
    order_id IN (SELECT 
            order_id
        FROM
            payments
        WHERE
            payment_status = 'refunded');
 
 -- Support-Handled Customer Accounts (Nested Multi-Level IN Subquery)
-- Using Customers, Orders, and Employees, write a query to find the customer_id, customer_name, city, and customer_type of customers who have placed at least one order
-- handled by an employee from the 'Support' department
 
 SELECT 
    customer_id, customer_name, city, customer_type
FROM
    customers
WHERE
    customer_id IN (SELECT 
            customer_id
        FROM
            orders
        WHERE
            employee_id IN (SELECT 
                    employee_id
                FROM
                    employees
                WHERE
                    department = 'support'));
 
  select * from categories;
  
  SELECT 
    *
FROM
    customers
WHERE
    customer_id IN (SELECT 
            customer_id
        FROM
            orders
        WHERE
            employee_id IN (SELECT 
                    employee_id
                FROM
                    employees
                WHERE
                    department = 'sales')
        GROUP BY customer_id
        HAVING COUNT(*) > 1);
 
 
 -- INTERMEDIATE LEVEL --
 -- Category Ceiling Benchmark (SELECT Scalar Subquery)
-- Using Products and Categories, write a query to list the product_id, product_name, and price of every
-- product in the 'Home Appliances' category, alongside a fourth column showing the highest price within that same category.

SELECT 
    product_id,
    product_name,
    price,
    (SELECT 
            MAX(price)
        FROM
            products
        WHERE
            category_id = (SELECT 
                    category_id
                FROM
                    categories
                WHERE
                    category_name = 'home appliances')) AS maximum_price
FROM
    products
WHERE
    category_id = (SELECT 
            category_id
        FROM
            categories
        WHERE
            category_name = 'home appliances');

select *,(select max(price) from products) from products;

-- Average Customer Spend (FROM Derived Table Subquery)
-- Using the Orders table, write a query with a subquery in the FROM clause to calculate the overall average total 
-- spending per customer across 'Delivered' orders.

SELECT 
    AVG(avg_cust)
FROM
    (SELECT 
        SUM(total_amount) avg_cust
    FROM
        orders
    WHERE
        order_status = 'delivered'
    GROUP BY customer_id) average;

SELECT 
    AVG(o.total_amount)
FROM
    orders o
        JOIN
    orders o2 ON o.order_id = o2.order_id
WHERE
    o.order_status = 'delivered';

-- Benchmark Customer Outperformers (HAVING Subquery)
-- Using Orders and Customers, write a query to find the customer_id and total 'Delivered' spending of customers whose total 'Delivered' order amount is
-- strictly greater than the total 'Delivered' order amount of 'Aman Sharma'.


SELECT 
    *
FROM
    customers
WHERE
    customer_id IN (SELECT 
            customer_id
        FROM
            orders
        WHERE
            order_status = 'delivered'
        GROUP BY customer_id
        HAVING SUM(total_amount) > (SELECT 
                SUM(total_amount)
            FROM
                orders
            WHERE
                customer_id = (SELECT 
                        customer_id
                    FROM
                        customers
                    WHERE
                        customer_name = 'Aman Sharma')
                    AND order_status = 'delivered'));
 
 select * from products;
 
 -- Above-Average Category Pricing (Correlated WHERE Subquery)
-- Using the Products table, write a correlated subquery to retrieve the product_id, product_name, category_id, and price of all products priced strictly higher than
-- the average price of products within their own category.

SELECT 
    product_id, product_name, category_id, price
FROM
    products p
WHERE
    price > (SELECT 
            AVG(price)
        FROM
            products
        WHERE
            category_id = p.category_id);

select category_id,avg(price) from products group by category_id;

-- Verified Category Buyers (Correlated EXISTS Subquery)
-- Using Customers, Orders, Order_Items, Products, and Categories, write a query using EXISTS to find the customer_id, customer_name, and city of customers who have purchased at least one product 
-- from the 'Books' category in a 'Delivered' order.
 
SELECT 
    *
FROM
    customers
WHERE
    customer_id IN (SELECT 
            customer_id
        FROM
            orders
        WHERE
            order_id IN (SELECT 
                    order_id
                FROM
                    order_items
                WHERE
                    product_id IN (SELECT 
                            product_id
                        FROM
                            products
                        WHERE
                            category_id IN (SELECT 
                                    category_id
                                FROM
                                    categories
                                WHERE
                                    category_name = 'electronics')))
        GROUP BY customer_id
        HAVING COUNT(*) > 1);

-- CORRELATED QUERIES QUESTIONS --


-- Using Products and Categories, write a correlated subquery to find the 2nd most expensive product in each category. Display category_name, product_id, product_name, and price. (Constraint: Do not use RANK(), DENSE_RANK(), ROW_NUMBER(), 
-- LIMIT, or OFFSET—rely purely on row-by-row correlated counting.)
SELECT 
    product_id,
    product_name,
    price,
    (SELECT 
            category_name
        FROM
            categories
        WHERE
            category_id = p.category_id) AS Category_Name
FROM
    products p
WHERE
    1 = (SELECT 
            COUNT(price)
        FROM
            products
        WHERE
            price > p.price
                AND category_id = p.category_id);

SELECT 
    *
FROM
    products p
WHERE
    category_id = (SELECT 
            category_id
        FROM
            categories
        WHERE
            category_id = p.category_id)
        AND 2 > (SELECT 
            COUNT(*)
        FROM
            products
        WHERE
            price > p.price
                AND category_id = p.category_id);

 SELECT 
    *
FROM
    payments;
 select category_id,max(price) from products group by category_id;
 
 -- Payment Method Parity (Double NOT EXISTS / Relational Division)
-- Using Customers, Orders, and Payments, write a correlated subquery to find the customer_id and customer_name of all customers (excluding 'Rahul Verma') who have used every payment_method
-- on 'Delivered' orders that 'Rahul Verma' has used on his 'Delivered' orders.


SELECT 
    *
FROM
    customers
WHERE
    customer_id IN (SELECT 
            customer_id
        FROM
            orders
        WHERE
            order_id IN (SELECT 
                    order_id
                FROM
                    payments
                WHERE
                    order_id IN (SELECT 
                            order_id
                        FROM
                            orders
                        WHERE
                            customer_id = (SELECT 
                                    customer_id
                                FROM
                                    customers
                                WHERE
                                    customer_name = 'Rahul Verma'))));
 
-- Sequential Order Growth Audit (Predecessor Row Correlation)
-- Using Customers and Orders, write a correlated subquery (without window functions) to
-- find all 'Delivered' orders whose total_amount is strictly greater than the total_amount of that same customer's immediately preceding 'Delivered' order (ordered by order_date). Display order_id, customer_id, customer_name, order_date, and total_amount.

 
 
 