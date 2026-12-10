-- USING ECOMMERCE SUBQUERY DATASET ---

select *,
case 
when total_amount>80000 then 'Top'
when total_amount>40000 then 'Middle'
when total_amount>10000 then 'Bottom'
else 'Normal'
end as category_tag
from orders;

select c.*,sum(total_amount),
case
when sum(total_amount)>100000 then 'Premium'
when sum(total_amount)>50000 then 'Regular'
else 'normal' 
end as Total_category
from customers c join orders o
on c.customer_id=o.customer_id
group by c.customer_id;

select c.*,sum(total_amount),
case 
when o.total_amount>70000 then'Premium'
when o.total_amount>50000 then'Normal'
else 'Basic'
end as category
 from customers c join orders o on c.customer_id=o.customer_id
 group by c.customer_id,category;

select c.customer_type,sum( case
when c.customer_type='Regular' then total_amount
end) as category
 from customers c join orders o on c.customer_id=o.customer_id
 group by c.customer_id;
 
 select c.customer_type,count( case
when c.customer_type='Regular' then 1
else 0
end) as category
 from customers c join orders o on c.customer_id=o.customer_id
 group by c.customer_type;
 
 -- Count the number of employees whose salary is greater than 50000. --
 select c.customer_type,sum( case
when c.customer_type='Regular' then total_amount
end) as category
 from customers c join orders o on c.customer_id=o.customer_id
 group by c.customer_id;
 
 select sum( case
when o.total_amount>50000 then 1
end) as category
 from customers c join orders o on c.customer_id=o.customer_id;
 
 select count(
 case 
 when salary>50000 then 1
 end )as salary_count
from employees;

select * from employees;
-- Calculate the total salary of employees working in the IT department only.

select sum(salary) from employees
where department='sales';

select sum(CASE 
								WHEN department='sales' then salary
                                else 0
					END) as total_salary
from employees;
-- Find department-wise Delhi employee counts.

SELECT department,count(city) FROM employees 
WHERE city='delhi' GROUP BY department;

SELECT sum( CASE
											WHEN city='Delhi' then 1
                                            else 0
								END) as City_wise_count
from employees group by department;

-- Calculate department-wise average salary of Bangalore employees only.

SELECT department,avg(salary) FROM employees 
WHERE city='bangalore' GROUP BY department; 

SELECT avg( CASE
											WHEN city='Bangalore' then salary
								END) as City_wise_count
from employees group by department;

-- Find departments where the number of Delhi employees is greater than 1.

SELECT department,count(*) FROM employees 
WHERE city='Delhi' GROUP BY department having count(*)>1; 

SELECT department ,count( CASE
											WHEN city='Delhi' then 1
								END) as City_wise_count
from employees group by department having City_wise_count>1;

-- Order Fulfillment Breakdown by City (COUNT(CASE WHEN ...) vs. SUM(CASE WHEN ...))
-- Using the Orders table, group by shipping_city and use CASE WHEN inside aggregate functions to display 
-- each shipping_city, total_orders, delivered_orders, and cancelled_orders.

select shipping_city,count(*) as total_order, count(case 
																	when order_status='Delivered' then 1
                                                                     else null end) as delivered_orders,
													count(case 
																	when order_status='Cancelled' then 1
                                                                     else null end) as Cancelled_orders
 from orders group by shipping_city order by total_order desc;


-- Net Paid vs. Refunded Cashflow (SUM(CASE WHEN ...) Signed Aggregation)
-- Using the Payments table, group by payment_method and use CASE WHEN inside SUM() to compute paid_amount (payment_status = 'Paid'), refunded_amount (payment_status = 'Refunded'), and net_collected_amount
-- (paid_amount - refunded_amount) in a single pass over the table.

select payment_method, sum(case
when payment_status='paid' then amount
else 0
end) as paid_amount,
sum( case when payment_status = 'Refunded' then amount
else 0 end) as refunded_amount,
sum(case
when payment_status='paid' then amount
WHEN payment_status = 'Refunded'
then -amount
else 0 end) as net_collected
from payments
group by payment_method;

select * from orders;

select customer_id,sum(case when 
shipping_city='Delhi' then total_amount
else 0 end) as total_sales
from orders
group by customer_id;

select customer_id,count(case when 
order_status='Cancelled' then order_status
else 0 end) as count_cancelled_orders
from orders
group by customer_id;

-- Calculate the percentage of Completed sales out of total sales.
select sum(case when 
payment_status ='paid' then amount
else 0 end ) as total_sales,
(sum(case when 
payment_status ='paid' then amount
else 0 end )/sum(amount))*100 as percentage_sales
from payments;

-- Find customers whose Delivered sales exceed 100000.
select customer_id,
sum(case when order_status='delivered' then total_amount
else 0 end) as total_sales
 from orders
 group by customer_id
 having total_sales>100000;
 
 -- Q1. Employee Salary Classification
-- From the Employees table, display employee_name and salary.
-- Use CASE WHEN to classify employees into three categories:
-- Salary below 40000 = 'Low Salary'
-- Salary between 40000 and 60000 = 'Medium Salary'
-- Salary above 60000 = 'High Salary'

select *,(case 
when salary>60000 then 'High Salary'
when salary>40000 then 'Medium Salary'
else 'Low Salary' end) as Salary_category
from employees;


-- Q2. Product Price Classification
-- From the Products table, display product_name and price.
-- Use CASE WHEN to classify products:
-- Price <= 1000 = 'Budget'
-- Price between 1001 and 10000 = 'Mid Range'
-- Price above 10000 = 'Premium'

select *,(case 
when price>10000 then 'High Budget'
when price>1000 then 'Medium Budget'
else 'Budget' end) as price_category
from products;

-- Q3. Product Stock Status
-- From the Products table, display product_name and stock_quantity.
-- Use CASE WHEN to classify stock:
-- Stock = 0 = 'Out of Stock'
-- Stock between 1 and 30 = 'Low Stock'
-- Stock between 31 and 100 = 'Medium Stock'
-- Stock above 100 = 'High Stock'

select product_name, stock_quantity,(case 
																		when stock_quantity>100 then 'High Stock'
                                                                        when stock_quantity>30 then 'Medium Stock'
                                                                        when stock_quantity>0 then 'Low Stock'
                                                                        else 'Out of Stock' end)  as stock_status
from products;
																	

-- Q4. Order Status Classification
-- From the Orders table, display order_id and order_status.
-- Use CASE WHEN to create a new column called delivery_category.
-- Delivered = 'Completed'
-- Cancelled = 'Cancelled'
-- Any other status = 'In Progress'

select order_id, order_status ,(CASE 
																WHEN order_status='delivered' then 'completed'
                                                                WHEN order_status='Cancelled' then 'Cancelled'
                                                                end) as order_status_cat
from orders;

-- Q5. Customer Type Classification
-- From the Customers table, display customer_name and customer_type.
-- Use CASE WHEN to create a new column:
-- Premium customers = 'VIP Customer'
-- Regular customers = 'Normal Customer'
 
 select customer_name, customer_type,(CASE 
																				WHEN customer_type='premium' and city='Delhi' then 'VIP customer'
																		
                                                                                WHEN customer_type='Regular' then 'Normal customer'
                                                                                else 'Normal VIP'
                                                                                end) as category
 from customers;
 select * from customers;
 
 select (case 
							when stock_quantity>50 then 'Healthy'
                            when stock_quantity>=20 then 'Moderate'
                            else 'Ciritical' end)  as stock_tier,
				count( *) as product_count,
                 sum(cost_price*stock_quantity) Inventory_Evaluation
 from products group by stock_tier;
 
select department,ROUND(avg(case 
										when joining_date < '2022-01-01' then salary
										end) ,2) as avg_senior_salary,
                           ROUND( avg(case 
										when joining_date >= '2022-01-01' then salary
										end) ,2) as avg_newer_salary
from employees group by department;

select c.category_name,count( case 
															when price >= 10000 then price
                                                            end) as high_ticketing_items,
											count( case 
															when price <10000 then price
                                                            end) as standard_ticketing,
											(round(avg(p.price-p.cost_price),2)) avg_profit_margin
 from products p join categories c on p.category_id=c.category_id
 group by c.category_name;

select c.customer_id, c.customer_name,
SUM( CASE WHEN p.payment_method='UPI' then amount end) as upi_spend,
SUM( CASE WHEN p.payment_method='credit card' then amount end) as credit_card_spend,
SUM( CASE WHEN p.payment_method='cash' then amount end) as cash_spend,
SUM( CASE WHEN p.payment_method='debit card' then amount end) as debit_card_spend
from customers c join orders o on c.customer_id=o.customer_id join 
payments p on p.order_id=o.order_id
group by c.customer_id, c.customer_name having 
upi_spend>70000 or credit_card_spend>70000 or cash_spend>70000
or debit_card_spend>70000;

select payment_method,sum(amount),sum(case 
when payment_method='Cash' then amount end) as cash_payment
 from payments
where payment_method!='Cash'
group by payment_method;




