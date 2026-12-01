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



