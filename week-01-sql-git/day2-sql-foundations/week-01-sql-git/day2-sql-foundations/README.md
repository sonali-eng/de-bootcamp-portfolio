# Day 2 - SQL Foundations

## 1. Assignment Objective

The objective of this assignment is to understand SQL database fundamentals, create relational tables, define constraints, insert sample data, and practise SQL queries using PostgreSQL.

This assignment also demonstrates basic Git and GitHub workflows, including feature branches, commits, pull requests, and merging.

## 2. Database Tables Created

Four relational tables were created.

### 1. Departments
Stores department information.

Columns:
- department_id (Primary Key)
- department_name

### 2. Employees
Stores employee details and manager relationships.

Columns:
- employee_id (Primary Key)
- employee_name
- department_id (Foreign Key)
- manager_id (Self-referencing Foreign Key)
- salary
- joining_date

### 3. Customers
Stores customer information.

Columns:
- customer_id (Primary Key)
- customer_name
- city
- email

### 4. Orders
Stores customer order information.

Columns:
- order_id (Primary Key)
- customer_id (Foreign Key)
- order_date
- order_amount
- status

## 3. Relationships Between Tables

The database contains the following relationships:

1. Departments to Employees:
   One department can have multiple employees. Each employee belongs to a department.

2. Employees to Employees:
   The manager_id column references employee_id in the same table to establish employee-manager relationships.

3. Customers to Orders:
   One customer can place multiple orders. Each order belongs to a customer.

These relationships are implemented using foreign key constraints.

## 4. SQL Concepts Used

The following SQL concepts were practised:

- DDL (Data Definition Language)
- CREATE TABLE
- PRIMARY KEY
- FOREIGN KEY
- NOT NULL
- UNIQUE
- CHECK constraints
- INSERT INTO
- SELECT
- INNER JOIN
- GROUP BY
- HAVING
- SUM()
- ORDER BY

## 5. Sample Data

The following sample records were inserted:

- 3 Departments
- 6 Employees
- 5 Customers
- 8 Orders

Additional scenarios included:

- An employee earning more than their manager.
- A customer without any orders.
- Orders with different dates and statuses.
- An invalid INSERT statement to test primary key constraint violations.

## 6. SQL Scripts

### 01_schema_ddl.sql

This script:
- Creates all four database tables.
- Defines primary and foreign key constraints.
- Adds other validation constraints.
- Inserts sample data.
- Includes a commented invalid INSERT statement for constraint testing.

### 02_queries_joins.sql

This script contains SQL practice queries using filtering, joins, grouping, and aggregate functions.

It includes a query to calculate total completed order revenue for each customer city.

The query:
- Joins customers and orders.
- Filters completed orders.
- Groups records by city.
- Calculates total revenue using SUM().
- Displays only cities with revenue greater than 1000 using HAVING.

## 7. Instructions to Run SQL Scripts

1. Install PostgreSQL.
2. Open DBeaver or pgAdmin.
3. Connect to your PostgreSQL database.
4. Open 01_schema_ddl.sql.
5. Execute the script to create tables and insert sample data.
6. Open 02_queries_joins.sql.
7. Execute the queries to view the results.

## 8. Tools Used

- PostgreSQL
- DBeaver
- Git
- GitHub
- VS Code

## 9. Learning Outcome

Through this assignment, I practised relational database design, SQL constraints, data insertion, JOIN operations, aggregate functions, and Git-based version control.

This assignment is part of my Data Engineering Bootcamp Portfolio.
