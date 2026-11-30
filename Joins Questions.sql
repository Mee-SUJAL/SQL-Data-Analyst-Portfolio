-- 1. Basic Inner Join (orders & product): Write a query to display the order_id, order_date, amount, 
-- and product_name for all orders that have a matching product_id.   --

select * from orders;
select * from customers;
select * from employees;
select * from products;

select o.order_id, o.order_date,o.amount,p.product_name from orders o join products p on o.product_id=p.product_id;

-- 2. Inner Join with Filtering (orders & customers): Write a query to list the emp_name, order_id, and amount for all 
-- orders where order_payment_type is 'upi' (matching orders.cust_id with customers.emp_id).
select e.emp_name, o.order_id,o.amount from orders o join employees e on o.cust_id=e.emp_id
where order_payment_type='UPI';

-- 3. Left Join (orders to product): Write a query to retrieve all order_ids along with their product_name, ensuring that orders with a product_id missing 
-- from the product table are still included in the result

select o.order_id,p.product_name from orders o right  join products p on o.product_id=p.product_id;

-- 4. Finding Unmatched Products (product to orders): Using a LEFT JOIN, find the product_id and product_name of
-- any product that has never been ordered.

select o.order_id,p.product_name from products p  left  join orders o on o.product_id=p.product_id;

-- 5. Finding Inactive Customers (customers to orders): Using a LEFT JOIN, find the emp_id and emp_name of all customers 
-- who have not placed any orders.

select e.emp_id,e.emp_name from employees e   left join orders o on o.cust_id=e.emp_id where o.cust_id is null;

-- 6. Three-Table Inner Join (customers, orders, & product): Write a query to display emp_name, product_name, order_date, and amount for 
-- all records that have valid matches across all three tables

select e.emp_name, p.product_name, o.order_date,o.amount from employees e join orders o on e.emp_id=o.cust_id
join products p on o.product_id=p.product_id;

-- 7. Join with Aggregation (customers & orders): Write a query to calculate the total amount spent by each customer, 
-- displaying their emp_name and total order amount.

select p.emp_name,sum(o.amount) from orders o  join employees p on o.cust_id=p.emp_id group by p.emp_name;

-- 8. Self Join (customers): Write a query to display each customer's emp_name alongside their manager's name by joining the customers
 -- table to itself using manager_id and emp_id.
 
 select m.emp_name, e.emp_name as Manager_Name from employees e join employees m on e.emp_id=m.manager_id;
select * from employees;

-- 9. Join with a WHERE Subquery (orders & product): Write a query to display the order_id, amount, and product_name for all orders whose 
-- amount is greater than the average amount of all orders.
select * from orders;
select o.order_id,o.amount, p.product_name from orders o join products p on o.product_id=p.product_id
where o.amount>(select avg(amount) from orders);

-- 10. Join with a FROM Subquery (customers & orders): Write a query to find the emp_name and total order count of customers who have
-- placed more than one order, by joining the customers table with a derived table that groups orders by cust_id.

select e.emp_name, count(o.cust_id) from employees e join orders o on e.emp_id=o.cust_id group by e.emp_id;
select * from (select e.emp_name, count(o.cust_id) from employees e join orders o on e.emp_id=o.cust_id group by cust_id) t1;

-- Print Department name, location and maximum salary from employees using joins--
select d.dept_id, max(e.salary) from employees e join (select dept_id,  max(salary) as max_salary from employees
group by dept_id)  dm on dm.dept_id=e.dept_id join department d on d.dept_id=e.dept_id
where dm.max_salary>e.salary group by d.dept_id;

select * from employees e join (select dept_id,  max(salary) as max_salary from employees
group by dept_id)  dm on dm.dept_id=e.dept_id join department d on d.dept_id=e.dept_id
where dm.max_salary>e.salary ;

select * from employees e where e.salary =(select max(salary) from employees
group by dept_id and e.salary>(select max(salary) from employees));

select * from employees e where 1=(select count(*) from employees where salary>e.salary and dept_id=e.dept_id);

select * from employees;
-- INTERMEDIATE TO ADVANCE QUESTIONS --
select order_id, order_date, amount, emp_name, product_name
from employees e  join orders o on e.emp_id=o.cust_id left join products p
on p.product_id=o.product_id;

select e.emp_name, e.salary,m.emp_name,m.salary from employees e join
employees m on e.salary>m.salary and e.manager_id=m.emp_id;

select emp_name,salary,total.maximum from employees e join (
select cust_id, max(amount) as maximum from orders group by cust_id) total on 
total.cust_id=e.emp_id;

select p.product_name,sum(amount) as total from orders o join products p on 
o.product_id=p.product_id and (o.order_payment_type='Upi' or
o.order_payment_type='card')
group by p.product_name having total>2000;
select * from employees ;
select * from orders ;

select emp_name,p.product_name from employees e left join orders o 
on e.emp_id=o.cust_id left join 
products p on p.product_id=o.product_id;

select m.emp_name as Manager,sum(o.amount)  from employees e inner
join employees m on m.emp_id=e.manager_id inner join orders o on 
o.cust_id=e.emp_id group by m.emp_name ;

SELECT 
    m.emp_name AS manager_name,
    SUM(o.amount) AS team_total_spending
FROM employees m
INNER JOIN employees e 
    ON m.emp_id = e.manager_id
INNER JOIN orders o 
    ON e.emp_id = o.cust_id
GROUP BY m.emp_name;

select * from orders;
select e.* from employees e join orders o on e.emp_id=o.cust_id join products p 
on p.product_id=o.product_id where
 o.amount=(select max(amount) from orders);
 
 select avg(amount) from orders group by cust_id;
 select sum(amount) from orders group by cust_id;
 
select * from employees e join 
(select cust_id,  avg(amount) as avg_amount from orders group by cust_id) average
on e.emp_id=average.cust_id
join (select o.cust_id, sum(amount) as total_sum from orders o group by cust_id) total
on total.cust_id=average.cust_id
where total.total_sum>=average.avg_amount;


-- omparing Against Average Spend (Derived Table Joins): Write a query using joins and derived tables to find the emp_name and total spending of customers whose total order amount 
-- is greater than the average total spending of all customers who have placed orders.
select * from employees e join 
 (select o.cust_id, sum(amount) as total_sum from orders o group by cust_id) total
on e.emp_id=total.cust_id
where total.total_sum>=(select avg(amount) as avg_amount from orders);

select * from orders o join orders p on o.cust_id=p.cust_id;
select * from order_items;
show tables;


-- Using Orders, Employees, Customers, Order_Items, and Products, find each employee_name and their department along with the total net profit ((unit_price - cost_price) * quantity) generated from 'Delivered' orders 
-- where the handling employee's city is different from the customer's city. Return only employees whose cross-city 
 -- net profit exceeds 20000.
select profit_table.employee_name,profit_table.department,sum(net_profit) from  (
select employee_name,department,((p.price - p.cost_price) * oi.quantity) as net_profit from customers c
 join orders o on c.customer_id=o.customer_id
join order_items oi on o.order_id=oi.order_id 
join products p on p.product_id=oi.product_id
join employees e on o.employee_id=e.employee_id
where o.order_status='delivered' and e.city!=c.city) profit_table
group by profit_table.employee_name,profit_table.department
having sum(net_profit)>20000; 


select * from orders;

select p.* from order_items oi join orders o on o.order_id=oi.order_id
right join products p on oi.product_id=p.product_id
join categories c on c.category_id=p.category_id
where o.order_status!='Delivered';

SELECT 
    p.product_id,
    p.product_name,
    cat.category_name
FROM Products p
INNER JOIN Categories cat 
    ON p.category_id = cat.category_id
LEFT JOIN (
    SELECT oi.product_id
    FROM Order_Items oi
    INNER JOIN Orders o 
        ON oi.order_id = o.order_id
    WHERE o.order_status = 'Delivered'
) delivered_items 
    ON p.product_id = delivered_items.product_id
WHERE delivered_items.product_id IS NULL;

select o.order_id, c.customer_name,p.product_name,p.price as catalog_price
,oi.unit_price as  billed_price, pa.payment_status from customers c
 join orders o on c.customer_id=o.customer_id
join order_items oi on o.order_id=oi.order_id 
join products p on p.product_id=oi.product_id
join payments pa on pa.order_id=o.order_id
where p.price!=oi.unit_price;


select * from (
select c.customer_id,c.customer_name,c.customer_type,
count( distinct cat.category_name) as counting,sum(o.total_amount)  from customers c
 join orders o on c.customer_id=o.customer_id
join order_items oi on o.order_id=oi.order_id 
join products p on p.product_id=oi.product_id
join categories cat on cat.category_id=p.category_id
where o.order_status='delivered'
group by c.customer_id
) count_sum where count_sum.counting>=2;

select e.*,sum(o.total_amount) as total_pay from employees e
 join orders o on o.employee_id=e.employee_id
join payments p on p.order_id=o.order_id
where department !='Sales' and o.order_status='delivered'
and p.payment_status='paid'
group by e.employee_id
having total_pay>(select avg(total_amount) from orders 
 where employee_id in (select employee_id from employees  where 
 department='sales' and orders.order_status='delivered'));
select * from payments;

select avg(p.amount) from payments p join orders o on o.order_id=p.order_id
join employees e on o.employee_id=e.employee_id
WHERE e.department = 'Sales'
          AND o.order_status = 'Delivered'
          AND p.payment_status = 'Paid';
          
select * from payments;
 
 SELECT 
    e.employee_id,
    e.employee_name,
    e.department,
    SUM(pay.amount) AS total_paid_amount
FROM Employees e
INNER JOIN Orders o 
    ON e.employee_id = o.employee_id
INNER JOIN Payments pay 
    ON o.order_id = pay.order_id
WHERE e.department <> 'Sales'
  AND o.order_status = 'Delivered'
  AND pay.payment_status = 'Paid'
GROUP BY e.employee_id, e.employee_name, e.department
HAVING SUM(pay.amount) > (
    SELECT AVG(sales_emp_total)
    FROM (
        SELECT SUM(p2.amount) AS sales_emp_total
        FROM Employees e2
        INNER JOIN Orders o2 
            ON e2.employee_id = o2.employee_id
        INNER JOIN Payments p2 
            ON o2.order_id = p2.order_id
        WHERE e2.department = 'Sales'
          AND o2.order_status = 'Delivered'
          AND p2.payment_status = 'Paid'
        GROUP BY e2.employee_id
    ) sales_totals
);