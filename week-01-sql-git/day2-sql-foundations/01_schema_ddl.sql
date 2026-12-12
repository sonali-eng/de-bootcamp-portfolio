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

INSERT INTO public.departments
(department_id, department_name)
VALUES(101, 'Engineering');

INSERT INTO public.departments
(department_id, department_name)
VALUES(102, 'Analytics');

INSERT INTO public.departments
(department_id, department_name)
VALUES(103, 'HR');

INSERT INTO public.departments
(department_id, department_name)
VALUES(104, 'Finance');

INSERT INTO customer VALUES
(201, 'Ankit Mehta', 'Indore', 'ankit@gmail.com'),
(202, 'Pooja Shah', 'Mumbai', 'pooja@gmail.com'),
(203, 'Karan Malhotra', 'Delhi', 'karan@gmail.com'),
(204, 'Riya Jain', 'Pune', 'riya@gmail.com'),
(205, 'Vikas Soni', 'Bhopal', 'vikas@gmail.com');
INSERT INTO orders VALUES
(301, 201, '2026-01-10', 5000, 'Completed'),
(302, 202, '2026-01-12', 7500, 'Pending'),
(303, 201, '2026-02-05', 3000, 'Completed'),
(304, 203, '2026-02-15', 9000, 'Cancelled'),
(305, 204, '2026-03-01', 4500, 'Completed'),
(306, 202, '2026-03-10', 6000, 'Pending'),
(307, 203, '2026-04-05', 2500, 'Completed'),
(308, 204, '2026-04-15', 8000, 'Pending');

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price NUMERIC(10,2)
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO products VALUES
(1, 'Laptop', 50000),
(2, 'Mobile', 20000),
(3, 'Keyboard', 1500),
(4, 'Mouse', 800),
(5, 'Monitor', 12000);

INSERT INTO order_items VALUES
(1, 301, 1, 1),
(2, 301, 3, 2),
(3, 302, 2, 1),
(4, 303, 4, 2),
(5, 304, 5, 1),
(6, 305, 3, 3),
(7, 306, 2, 2),
(8, 307, 1, 1);



