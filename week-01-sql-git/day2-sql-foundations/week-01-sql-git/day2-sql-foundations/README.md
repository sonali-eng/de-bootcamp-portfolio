# Day 2 - SQL Foundations

## 1. Assignment Title and Objective

**Assignment:** SQL Foundations – Database Schema, Sample Data and Queries

**Objective:**

The objective of this assignment is to understand relational database concepts, create database tables, define constraints, insert sample records, and practise SQL queries using PostgreSQL.

This assignment focuses on SQL fundamentals, table relationships, joins, filtering, grouping, and aggregate functions.

## 2. Database Tables Created

Four tables were created:

### 1. Departments
Stores department information.

Columns:
- department_id (Primary Key)
- department_name

### 2. Employees
Stores employee information and reporting relationships.

Columns:
- employee_id (Primary Key)
- employee_name
- department_id (Foreign Key)
- manager_id (Self-referencing Foreign Key)
- salary
- joining_date

### 3. Customers
Stores customer details.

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

1. **Departments and Employees:** One department can have multiple employees. The department_id column connects both tables.

2. **Employees and Employees:** The manager_id column references employee_id in the same table. This creates a self-referencing relationship between employees and their managers.

3. **Customers and Orders:** One customer can place multiple orders. The customer_id column connects the Customers and Orders tables.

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
- WHERE
- INNER JOIN
- LEFT JOIN
- GROUP BY
- HAVING
- ORDER BY
- Aggregate Functions (SUM, COUNT, AVG)

## 5. Sample Data Inserted

The following sample records were inserted:

| Table | Number of Records |
|---|---:|
| Departments | 3 |
| Employees | 6 |
| Customers | 5 |
| Orders | 8 |

Additional scenarios included:

- An employee earning more than their manager.
- A customer who has not placed any orders.
- Orders with different dates and statuses.
- An invalid INSERT statement to test primary key constraint violations.

## 6. SQL Scripts and Query Explanations

### File 1: 01_schema_ddl.sql

This script performs the following operations:

- Creates all four database tables.
- Defines primary key and foreign key constraints.
- Applies NOT NULL, UNIQUE and CHECK constraints.
- Inserts sample data into all tables.
- Includes a commented invalid INSERT statement to demonstrate constraint violations.

### File 2: 02_queries_joins.sql

This script contains SQL queries for practising data retrieval, joins, filtering, and aggregation.

**Query 1: Retrieve all employees**

Displays employee details from the Employees table.

**Query 2: Retrieve employees with department names**

Uses INNER JOIN to combine Employees and Departments tables.

**Query 3: Find employees earning more than their managers**

Uses a self JOIN on the Employees table to compare employee and manager salaries.

**Query 4: Find customers without orders**

Uses LEFT JOIN to identify customers who have not placed any orders.

**Query 5: Calculate total completed order revenue by customer city**

Uses INNER JOIN, WHERE, GROUP BY, SUM() and HAVING to calculate completed order revenue for each city and display only cities with revenue greater than 1000.

## 7. Instructions to Run SQL Scripts

Follow these steps to execute the SQL scripts:

1. Install PostgreSQL.
2. Open DBeaver or pgAdmin.
3. Connect to your PostgreSQL database.
4. Open the `01_schema_ddl.sql` file.
5. Execute the script to create tables and insert sample data.
6. Open the `02_queries_joins.sql` file.
7. Execute the queries to retrieve and analyse the data.
8. Verify the output of each query.

**Note:** Execute the schema and data insertion script before running the query script.

## 8. Tools Used

- PostgreSQL
- DBeaver
- SQL
- Git
- GitHub
- Visual Studio Code

## 9. Learning Outcomes

Through this assignment, I gained practical experience in:

- Designing relational database schemas.
- Creating tables and defining constraints.
- Establishing relationships using foreign keys.
- Inserting and validating sample data.
- Writing SQL queries using different JOIN operations.
- Performing aggregations using GROUP BY and HAVING.
- Managing code using Git and GitHub.

---

**Project:** Data Engineering Bootcamp Portfolio  
**Week:** 01  
**Day:** 02  
**Topic:** SQL Foundations
