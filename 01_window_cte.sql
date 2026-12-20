/*
1. Top-2 Earners Per Department (CTE + Window Ranking):
   - Join dbo.Employees and dbo.Departments.
   - Inside a CTE, rank employees within each department by salary DESC using
     DENSE_RANK() (so ties like Neha & Kabir at 110,000 both stay!).
   - In the outer query, return only employees with salary_rank <= 2.
   - Bonus check: Try changing DENSE_RANK() to ROW_NUMBER() and RANK() in a
     comment or extra query to observe the difference on ties!
*/

--select * from departments d ;
--
--select * from employees e ;
--using dense_rank()
with cte_drank as
(select emp_id,emp_name,e.dept_id ,dept_name,salary, dense_rank() over(partition by dept_name order by salary desc) as rnk
from 
employees e 
join departments d 
on e.dept_id =d.dept_id )
select emp_id, emp_name, dept_id, dept_name, salary from
 cte_drank where rnk <=2;

--using rank()
with cte_rank as
(select emp_id,emp_name,e.dept_id ,dept_name,salary, rank() over(partition by dept_name order by salary desc) as rnk
from 
employees e 
join departments d 
on e.dept_id =d.dept_id )
select emp_id, emp_name, dept_id, dept_name, salary from
 cte_rank where rnk <=2;

--using row_number()
with cte_rownum as
(select emp_id,emp_name,e.dept_id ,dept_name,salary, row_number() over(partition by dept_name order by salary desc) as rnk
from 
employees e 
join departments d 
on e.dept_id =d.dept_id )
select emp_id, emp_name, dept_id, dept_name, salary from
 cte_rownum where rnk <=2;


/*2. Monthly Running Revenue & Month-over-Month (MoM) Growth:
   - Step 1 (CTE): Aggregate COMPLETED orders by month (`FORMAT(order_date, 'yyyy-MM')`)
     to get `monthly_rev`.
   - Step 2 (Outer Query):
     a) Calculate cumulative running revenue using:
        SUM(monthly_rev) OVER (
            ORDER BY sales_month
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        )
     b) Fetch the previous month's revenue using LAG(monthly_rev, 1, 0).
     c) Calculate MoM % growth safely using NULLIF(..., 0) so dividing by 0
        never crashes!
*/

--select * from orders o ;
--step 1
with monthly_rev as( select
TO_CHAR(order_date,'YYYY-MM') AS sales_month,sum(total_amount) as monthly_rev
from orders o
where status='COMPLETED'
group by TO_CHAR(order_date,'YYYY-MM')
)

--select * from monthly_rev;

--select sales_month,monthly_rev,
--sum(monthly_rev) over(order by sales_month  ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)
--from monthly_rev

--step 2
--select sales_month,monthly_rev,
--sum(monthly_rev) over(order by sales_month  ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW),
--LAG(monthly_rev, 1, 0) over(order by sales_month) as prev_month_rev
--from monthly_rev;

--step 3
select sales_month,monthly_rev,
sum(monthly_rev) over(order by sales_month  ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW),
LAG(monthly_rev, 1, 0) over(order by sales_month) as prev_month_rev,

ROUND(
        (
            (monthly_rev - LAG(monthly_rev, 1, 0) OVER (
                ORDER BY sales_month
            )) * 100.0
        ) /
        NULLIF(
            LAG(monthly_rev, 1, 0) OVER (
                ORDER BY sales_month
            ), 0
        ),
        2
    ) AS mom_growth_percentage
from monthly_rev;

/*Finding and Removing Duplicates (`dbo.RawEvents`):
   - Step A (Audit): Write a GROUP BY + HAVING COUNT(*) > 1 query on
     `dbo.RawEvents` to list every duplicate `event_id` and how many copies exist.
   - Step B (Preview): Write a CTE using:
     ROW_NUMBER() OVER (PARTITION BY event_id ORDER BY ingested_at DESC, stg_id DESC) AS rn
     and SELECT only the rows where `rn > 1` (the stale copies to remove).
   - Step C (Remove): Delete the duplicates (`DELETE FROM RankedDupes WHERE rn > 1;`)
     and verify with `SELECT * FROM dbo.RawEvents;` that 8 clean unique events remain!

*/

select * from RawEvents;

Step 1: Audit – Find duplicate event_ids
select event_id,count(*)
from RawEvents 
group by (event_id ) 
having count(*)>1;

WITH RankedDupes AS
(
select stg_id,row_number() over(partition by event_id order by ingested_at,stg_id desc) as rn
from RawEvents)

--Step B (Preview)
    SELECT *
    FROM RankedDupes
    WHERE rn > 1

 -- Step C (Remove)

WITH RankedDupes AS
(
select stg_id,row_number() over(partition by event_id order by ingested_at,stg_id desc) as rn
from RawEvents)

DELETE FROM RawEvents
WHERE stg_id IN
(
    SELECT stg_id
    FROM RankedDupes
    WHERE rn > 1
);
--Verify 
select event_id,count(*)
from RawEvents 
group by (event_id ) 
having count(*)>1;


