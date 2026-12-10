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


