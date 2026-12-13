select * from employees e, (select emp_name, salary from employees) emp;

select emp_name from employees e, (select emp_);

select  count(*) from employees e, employees e2;

select * from employees e, (select  dept_name from department where dept_id=1) t1;

select * from employees e, (select  dept_id,dept_name from department where dept_id=2) t1
where e.dept_id=t1.dept_id;
select avg(salary) from employees group by dept_id;

select * from employees e, (select dept_id,avg(salary) as avg_salary from employees group by dept_id)t
where e.dept_id=t.dept_id and salary>avg_salary;

select * from department e, (select dept_id,emp_id from employees where manager_id is null) t
where e.dept_id=t.dept_id;

select * from ( select sum(salary) from employees where dept_id=3) it,
(select sum(salary) from employees where dept_id=4 ) sales;

select * from ( select sum(salary) from employees  where dept_id=(select dept_id from department where dept_name='finance'))it,
(select sum(salary) from employees where dept_id=(select dept_id from department where dept_name='it' )) sales;

select min(avg_salary) from (select avg(salary) as avg_salary from employees group by dept_id) t1;

select * from employees e where 2> (select count(*) from employees where salary>e.salary and dept_id=e.dept_id);
select sum(salary) from employees;

select  * from employees e,
(select  (salary/(select sum(salary) from employees))*100 as Percentage from employees) t1;

select *,  (salary/(select sum(salary) from employees where dept_id=e.dept_id))*100 as Percentage 
 from employees e; 
select *, (select sum(salary) from employees) from employees;

insert into department value(5,'Support','India');

select * from payments;
update employees set salary = 100000 where emp_name= 'Charlie';

set sql_safe_updates=0;


select c.category_id,c.category_name,sum(o.total_amount) as total_revenue,
sum(oi.unit_price - p.cost_price) total_profit,
round(((sum(oi.unit_price - p.cost_price)/sum(o.total_amount) )*100),2) as profit_margin
 from orders o
join order_items oi on o.order_id=oi.order_id
join products p on oi.product_id=p.product_id join categories c
on p.category_id=c.category_id
where o.order_status='delivered' 
group by c.category_id;

select sum(amount) total_revenue,(select sum(amount)-sum(total_amount) from orders 
where order_status='cancelled') as net_revenue,
count(case when order_status='delivered' then 1 end) as counting
 from orders o join payments p on p.order_id=o.order_id
 where order_status='delivered' and payment_status!='refunded'
 and payment_date between '2025-01-01' and '2025-02-01'; 
 
 select * from customers;
 
 select sum(stocks.max_stock),count(stocks.max_stock) from(
select c.category_name,sum(p.stock_quantity * p.cost_price)as working_capital,
sum(p.stock_quantity
) as max_stock
 from products p  join  categories c  on p.category_id=c.category_id
left join order_items o on o.product_id=p.product_id
where o.order_id is null group by c.category_name) stocks;

select sum(case when c.customer_type='Premium' then total_amount end) 
				premium_sum,
			sum(case when c.customer_type='Regular' then total_amount end)
               regular_sum,
			count(case when c.customer_type='Premium' then 1 end) 
				premium_count,
			count(case when c.customer_type='Regular' then 1 end) 
				regular_count,
			avg(case when c.customer_type='Regular' then total_amount end) 
				regular_average,
			avg(case when c.customer_type='Premium' then total_amount end) 
				premium_average
 from customers c join orders o on o.customer_id=c.customer_id
 and o.order_status='delivered'
 group by c.customer_type;
 

select c.category_name,sum(p.stock_quantity * p.cost_price)as working_capital,
sum(p.stock_quantity) as max_stock
 from products p  join  categories c  on p.category_id=c.category_id
left join order_items o on o.product_id=p.product_id
where o.order_id is null group by c.category_name;

SELECT p.product_name, (p.stock_quantity * p.cost_price)
 AS tied_capital FROM Products p WHERE p.product_id NOT IN (SELECT product_id FROM Order_Items);


select sum(t.net_revenue) from(
select c.customer_id,c.customer_type,c.city,
(count(o.order_id)/(select count(order_id) from orders))*100 as count_percent,
(sum(o.total_amount)/ (select sum(total_amount) from orders))*100
 as net_revenue,sum(o.total_amount) as net
 from customers c join orders o on o.customer_id=c.customer_id
 where o.order_status='delivered'
 group by c.customer_id having count(*)>1) t;
 
 select sum(t1.percent) from (
 select (sum(total_amount)/ (select sum(total_amount)  
from orders))*100 as percent from orders group by customer_id) t1;


select sum(rev.net_revenue),sum(rev.salary) from (
select o.employee_id,e.employee_name,
sum(o.total_amount) as net_revenue,e.salary,
count(*) as orders,round((sum(o.total_amount)/e.salary),2) as 'revenue/salary'
 from employees e join orders o on o.employee_id=e.employee_id
 group by o.employee_id order by net_revenue desc) rev;
 
 select e.*
 from employees e left join orders o on o.employee_id=e.employee_id
 where o.employee_id is null;
 
 select c.city,c.state,
 sum(o.total_amount) as net_revenue,count(oi.quantity) quantity,
 avg(o.total_amount) as AOV
 from customers c join orders o on o.customer_id=c.customer_id
 join order_items oi on oi.order_id=o.order_id join products p on 
 p.product_id=oi.product_id where o.order_status='delivered'
group by c.city,c.state order by 
 net_revenue desc limit 3;
 
 select count(oi.quantity)
 from customers c join orders o on o.customer_id=c.customer_id
 join order_items oi on oi.order_id=o.order_id join products p on 
 p.product_id=oi.product_id where c.city='mumbai';
 
 select p.payment_method,count(*),sum(p.amount),avg(p.amount)
 from orders o join payments p on p.order_id=o.order_id
 where o.order_status='cancelled' and p.payment_status='refunded'
 group by p.payment_method;
 
select  p.product_id,
p.product_name,
c.category_name,
p.price,
(select avg(price) from products where category_id=p.category_id),
oi.quantity
 from products p join categories c on c.category_id=p.category_id
 join order_items oi on oi.product_id=p.product_id
 where p.price>(select avg(price) from products where category_id=p.category_id)
 group by  p.product_id,
p.product_name,
c.category_name,
p.price;

select count(case when order_date between '2025-01-01' and '2025-01-30' 
then 1 end) jan ,
count(case when order_date between '2025-02-01' and '2025-02-28' 
then 1 end) feb
 from orders where order_status='Delivered';

select * from (
select p.product_id,p.product_name,sum(o.total_amount) as net_revenue,(sum(o.total_amount)/(select sum(total_amount) from orders))*100 as percent
from order_items oi join products p on p.product_id=oi.product_id join orders o on o.order_id=oi.order_id
where o.order_status='delivered' group by p.product_id order by net_revenue desc limit 5) rev;


select * from (
select oi.product_id,p.product_name,count(oi.product_id) as total_orders,p.stock_quantity,sum(oi.quantity) total_order_placed,sum(o.total_amount)
from order_items oi join products p on p.product_id=oi.product_id join orders o on o.order_id=oi.order_id
where o.order_status='delivered' group by oi.product_id having count(oi.product_id)>=1 order by p.stock_quantity desc limit 10) revenue;
select  * from products; -- Here  Macbook has the highest order revenue but its price is also high and sales are very low so we can skip these items to restock 

select * from employees e where 1>(select count(distinct salary ) from employees where salary>e.salary);

select * from customers c where c.customer_id  in 
(select customer_id from orders o where 2>(select count(distinct total_amount ) from orders where total_amount>o.total_amount));
select * from orders o where 2>(select count(distinct total_amount ) from orders where total_amount>o.total_amount);

select payment_method,sum(amount)
 from payments where payment_status='paid' group by payment_method having sum(amount)>50000;
 
 select e.employee_id,count(o.employee_id) 
 from employees e  left join orders o on e.employee_id=o.employee_id
 group by e.employee_id;
 
 select c.category_id,c.category_name,sum(oi.quantity*oi.unit_price) as total_revenue
 from orders o join order_items oi on oi.order_id=o.order_id join products p on p.product_id=oi.product_id
 join categories c on c.category_id=p.category_id
 group by c.category_id order  by total_revenue desc;
 
 select e.employee_name,d.employee_name,e.joining_date
 from employees e join employees d on e.employee_id=d.employee_id
 where e.joining_date=e.joining_date;
 
 select * from employees e where e.employee_id not in (select employee_id from orders);
 select * from payments;
 select * from employees e where 2>(select count(*) from employees where salary>e.salary);

select * from products p where p.price>(select avg(price) from products where category_id=p.category_id);
select * from customers c where c.customer_id in (select customer_id from payments where payment_status='paid'
 group by customer_id having count(customer_id)>1);
 
 select (case when total_amount>50000 then 'High'
						when total_amount>5000 then 'Mid'
                        else 'Low' end ) as price_bucket,
				count(case when total_amount>50000 then 1
						when total_amount>5000 then 1
                        else 1 end) as Orders,
				sum(case when total_amount>50000 then total_amount
						when total_amount>5000 then total_amount
                        else total_amount end) as revenue
from orders where order_status='delivered'
group by price_bucket;

select employee_name,count(employee_name) total_delivered_orders,
sum(datediff(order_date,joining_date)) 'diff. b/w Joining and Orders',
sum(total_amount) revenue
 from employees e join orders o on o.employee_id=e.employee_id
 where department='sales' 
 group by employee_name;

select count(same_city.employee_id),count(cross_city.employee_id) from (
select e.employee_id,e.employee_name,e.city,o.shipping_city
 from employees e join orders o on o.employee_id=e.employee_id
 where o.order_status='Delivered' and e.city=o.shipping_city) as same_city
 join (select e.employee_id,e.employee_name,e.city,o.shipping_city
 from employees e join orders o on o.employee_id=e.employee_id
 where o.order_status='Delivered' and e.city!=o.shipping_city) cross_city 
 on same_city.employee_id=cross_city.employee_id;
 
 select c.customer_id,c.customer_name,sum(case
								when c.signup_date between '2024-01-01' and '2024-06-30'
                                then o.total_amount end) as H1_2024_Total,
			sum(case
							when c.signup_date between '2024-06-30' and '2024-12-31'
							then o.total_amount end) as H2_2024_Total,
			avg(case
							when c.signup_date between '2024-06-30' and '2024-12-31'
							then o.total_amount end) as H2_2024_Avg,
			avg(case
							when c.signup_date between '2024-06-30' and '2024-12-31'
							then o.total_amount end) as H2_2024
 from customers c join orders o on o.customer_id=c.customer_id
 group by c.customer_id order by sum(o.total_amount) desc;
 select * from products;
 
 select c.customer_id,sum(o.total_amount) as net_rev,
 (sum(o.total_amount)/( select sum(total_amount) from orders))*100 as percentage
 from orders o join customers c on c.customer_id=o.customer_id
 group by c.customer_id order by net_rev desc limit 5;
 
 select c.category_name,sum(p.stock_quantity) stock_in_hand,sum(oi.quantity) as orders,
 sum(o.total_amount),round((sum(oi.quantity)/sum(p.stock_quantity)),3)*100 as used_percent
 from orders o join order_items oi on oi.order_id=o.order_id join products p on p.product_id=oi.product_id
 join categories c on c.category_id=p.category_id
 where o.order_status='delivered' group by c.category_name;
 
 select c.category_id,sum(oi.quantity),sum(c.stock_quantity),(sum(oi.quantity)/sum(c.stock_quantity))*100
 from order_items oi join products c on c.product_id=oi.product_id
 group by c.category_id;