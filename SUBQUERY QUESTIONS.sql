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

select product_id, product_name, price,(
select max(price) from products where category_id
= (select category_id from categories where category_name
='home appliances')) as maximum_price from products
where category_id = (select category_id from categories where category_name
='home appliances');

select *,(select max(price) from products) from products;

-- Average Customer Spend (FROM Derived Table Subquery)
-- Using the Orders table, write a query with a subquery in the FROM clause to calculate the overall average total 
-- spending per customer across 'Delivered' orders.

select avg(avg_cust) from (
select sum(total_amount) avg_cust from orders
where order_status='delivered'
group by customer_id) average;

select avg(o.total_amount) from orders o join orders o2 
on o.order_id=o2.order_id where o.order_status='delivered';

-- Benchmark Customer Outperformers (HAVING Subquery)
-- Using Orders and Customers, write a query to find the customer_id and total 'Delivered' spending of customers whose total 'Delivered' order amount is
-- strictly greater than the total 'Delivered' order amount of 'Aman Sharma'.


select * from customers where customer_id in (
select customer_id from orders  where order_status='delivered'
group by customer_id having sum(total_amount)>
(select sum(total_amount) from orders where customer_id =
(select customer_id from customers where customer_name= 'Aman Sharma')
and order_status='delivered'));
 
 select * from products;
 
 -- Above-Average Category Pricing (Correlated WHERE Subquery)
-- Using the Products table, write a correlated subquery to retrieve the product_id, product_name, category_id, and price of all products priced strictly higher than
-- the average price of products within their own category.

select product_id, product_name, category_id, price from products p 
where price>(select avg(price) from products  where category_id=p.category_id) ;

select category_id,avg(price) from products group by category_id;

-- Verified Category Buyers (Correlated EXISTS Subquery)
-- Using Customers, Orders, Order_Items, Products, and Categories, write a query using EXISTS to find the customer_id, customer_name, and city of customers who have purchased at least one product 
-- from the 'Books' category in a 'Delivered' order.
 
select * from customers where customer_id in(
 select customer_id from orders where order_id in (
 select order_id from order_items where product_id in(
select product_id from products where category_id in (
select category_id from categories where category_name='electronics')))
group by customer_id having count(*)>1);

-- CORRELATED QUERIES QUESTIONS --


-- Using Products and Categories, write a correlated subquery to find the 2nd most expensive product in each category. Display category_name, product_id, product_name, and price. (Constraint: Do not use RANK(), DENSE_RANK(), ROW_NUMBER(), 
-- LIMIT, or OFFSET—rely purely on row-by-row correlated counting.)
select product_id, product_name,price,
(select category_name from categories  where category_id=p.category_id)
as Category_Name
 from products p where
 1= (select count(price) from products where price>p.price and 
category_id=p.category_id);

select * from products p where category_id =
(select category_id from categories where category_id=p.category_id)
and 2>(select count(*) from products where price>p.price and
 category_id=p.category_id);

 select * from payments;
 select category_id,max(price) from products group by category_id;
 
 -- Payment Method Parity (Double NOT EXISTS / Relational Division)
-- Using Customers, Orders, and Payments, write a correlated subquery to find the customer_id and customer_name of all customers (excluding 'Rahul Verma') who have used every payment_method
-- on 'Delivered' orders that 'Rahul Verma' has used on his 'Delivered' orders.


select * from customers where customer_id  in (select customer_id from orders 
where order_id in (
select order_id from payments where order_id in (select order_id from orders 
where customer_id=(select customer_id from customers
 where customer_name='Rahul Verma'))));
 
-- Sequential Order Growth Audit (Predecessor Row Correlation)
-- Using Customers and Orders, write a correlated subquery (without window functions) to
-- find all 'Delivered' orders whose total_amount is strictly greater than the total_amount of that same customer's immediately preceding 'Delivered' order (ordered by order_date). Display order_id, customer_id, customer_name, order_date, and total_amount.

select * from orders where order_status='delivered' and 
total_amount>(select ;
 
 
 