CREATE TABLE public.employees (
	employee_id int4 NOT NULL,
	employee_name varchar(100) NULL,
	department varchar(50) NULL,
	salary numeric(10, 2) NULL,
	joining_date date NULL,
	managerid int4 NULL,
	CONSTRAINT employees_employee_id_not_null NOT NULL employee_id,
	CONSTRAINT employees_pkey PRIMARY KEY (employee_id)
);

INSERT INTO public.employees
(employee_id, employee_name, department, salary, joining_date, managerid)
VALUES(1, 'Amit','Engineering',75000.00, '2023-01-15',3);
INSERT INTO public.employees
(employee_id, employee_name, department, salary, joining_date, managerid)
VALUES(2,'Priya','Analytics',65000.00, '2023-03-10',4);
INSERT INTO public.employees
(employee_id, employee_name, department, salary, joining_date, managerid)
VALUES(3, 'Rahul','Engineering',85000.00, '2022-11-20',1);
INSERT INTO public.employees
(employee_id, employee_name, department, salary, joining_date, managerid)
VALUES(4, 'Neha','HR',55000.00, '2024-02-01',5);
INSERT INTO public.employees
(employee_id, employee_name, department, salary, joining_date, managerid)
VALUES(5, 'Vikas','Analytics',70000.00, '2023-07-12',2);
INSERT INTO public.employees
(employee_id, employee_name, department, salary, joining_date, managerid)
VALUES(6, 'Varun','Engineering',90000.00, '2026-01-01',9);



CREATE TABLE public.departments (
	department_id int4 NOT NULL,
	department_name varchar(50) NULL,
	CONSTRAINT departments_department_id_not_null NOT NULL department_id,
	CONSTRAINT departments_pkey PRIMARY KEY (department_id)
);

CREATE TABLE public.customer (
	customer_id int4 NULL,
	customer_name varchar NULL,
	city varchar NULL,
	email varchar NULL
);


CREATE TABLE public.orders (
	order_id int4 NULL,
	customer_id int4 NULL,
	order_date date NULL,
	order_amount float8 NULL,
	status varchar NULL
);


CREATE TABLE public.daily_sales (
	sale_date date NULL,
	sale_amount int4 NULL
);

