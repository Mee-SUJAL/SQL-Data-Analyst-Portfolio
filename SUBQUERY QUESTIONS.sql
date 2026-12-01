-- SUBQUERY QUESTIONS --
-- ECOMMERCE SUBQUERY TABLE USED --

-- Above-Average Departmental Compensation (WHERE Scalar Subquery)
-- Using the Employees table, write a query to retrieve the employee_id, employee_name, department, and salary of all employees who earn strictly more
-- than the average salary of the 'Sales' department
 
 select * from employees where salary>(select avg(salary) from employees
 where department='Sales');
 
 -- Category-Filtered Product Catalog (WHERE Multi-Row IN Subquery)
-- Using Products and Categories, write a query to display the product_id, product_name, price, and stock_quantity of all products that
-- belong to either the 'Electronics' or 'Laptops' category
 
 select product_id,product_name, price,stock_quantity from products
 where category_id in (select category_id from categories where 
 category_name='Electronics' or category_name='laptops'); 
 
 -- Unassigned Staff Audit (WHERE Multi-Row NOT IN Subquery)
-- Using Employees and Orders, write a query to identify the employee_id, employee_name, department, and city of all
-- employees who have never handled any order
 
 select employee_id, employee_name, department, city from employees
 where employee_id not in (select employee_id from orders);
 
 -- Refunded Order Reconciliation (WHERE IN Subquery)
-- Using Orders and Payments, write a query to retrieve the order_id, customer_id, order_date, order_status, and total_amount for all 
-- orders that have a 'Refunded' payment status.

select order_id, customer_id, order_date, order_status, total_amount from orders
where order_id in (select order_id from payments where payment_status='refunded');
 
 -- Support-Handled Customer Accounts (Nested Multi-Level IN Subquery)
-- Using Customers, Orders, and Employees, write a query to find the customer_id, customer_name, city, and customer_type of customers who have placed at least one order
-- handled by an employee from the 'Support' department
 
 select customer_id, customer_name, city,customer_type from customers 
 where customer_id in (select customer_id from orders where 
 employee_id in (select employee_id from employees 
 where department ='support'));
 
  select * from categories;
  
  select * from customers where customer_id in(
select  customer_id from orders where employee_id in (select employee_id from employees 
 where department ='sales')
 group by customer_id having count(*)>1) ;
 
 
 -- INTERMEDIATE LEVEL --
 -- Category Ceiling Benchmark (SELECT Scalar Subquery)
-- Using Products and Categories, write a query to list the product_id, product_name, and price of every
-- product in the 'Home Appliances' category, alongside a fourth column showing the highest price within that same category.

select product_id, product_name, price,(select max(price) from
products group by category_id) products
where category_id in (select category_id from categories
where category_name='home appliances');
 