/* Display completed orders where the order amount is greater
        than 200. Show the order ID, customer ID, order date, amount,
        and status.
*/

select order_id,customer_id,order_date,order_amount,status from orders o 
where status='Completed'
and order_amount>200;

/* Display total completed order revenue for each customer city.
        Show only cities where the total revenue is greater than 1000.
*/

select c.city ,sum(order_amount) as total_revenue
 from orders o 
join customer c 
on c.customer_id =o.customer_id 
and o.status ='Completed'
group by c.city 
having sum(order_amount)>1000

/*Display all customers and their total order amount. Include
        customers who have not placed any orders.
*/
select c.customer_name ,sum(o.order_amount ) as total_order_amount
from customer c 
left join orders o
on c.customer_id =o.customer_id 
group by customer_name

/* d.  Find customers who have never placed an order.*/
select *
from customer c 
left join orders o
on c.customer_id =o.customer_id
where o.order_id is null

/*Display employee names along with their department names. */
select  employee_name,department
from employees e 


/*Display each employee’s name and their manager’s name. Also
        identify employees whose salary is greater than their manager’s
        salary.
*/

select e.employee_name as emp_name,m.employee_name as manager_name  from employees e
join employees m
on e.managerid =m.employee_id
where e.salary>m.salary;

/*write a query that joins
    Customers, Orders, OrderItems, and Products.*/
SELECT
    c.customer_name,
    o.order_id,
    p.product_name,
    oi.quantity,
    p.price
FROM customer c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
INNER JOIN products p
    ON oi.product_id = p.product_id;

/*Use a CASE expression to categorize employees into salary bands such
    as Low, Medium, and High.*/

SELECT
    employee_id,
    employee_name,
    salary,
    CASE
        WHEN salary < 50000 THEN 'Low'
        WHEN salary <= 90000 THEN 'Medium'
        ELSE 'High'
    END AS salary_band
FROM employees;

/* Find the second-highest salary in the Employees table */
SELECT DISTINCT salary
FROM employees
ORDER BY salary DESC
OFFSET 1
LIMIT 1;

/*  Display monthly order revenue. */
select TO_CHAR(order_date, 'Month YYYY') AS order_month, sum(order_amount)
from orders
group by TO_CHAR(order_date, 'Month YYYY')  



