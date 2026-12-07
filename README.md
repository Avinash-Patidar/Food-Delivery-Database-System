# Food Delivery Database System

## Documentation Overview

This README covers the following sections:

1. Project Overview
2. Objectives
3. Database Design
4. Database Tables
5. Relationships
6. Technologies Used
7. SQL Concepts Used
8. Views
9. Stored Procedures
10. Stored Functions
11. Indexing and Query Optimization
12. How to Run the Project
13. Project Structure
14. EER Diagram
15. Project Summary

---

## 1. Project Overview

The Food Delivery Database System is a MySQL-based relational database project designed to represent the core operations of a simplified food delivery platform.

The system manages customers, addresses, restaurants, food items, orders, order items, payments, delivery partners, deliveries, and customer reviews.

The project demonstrates how a real-world application can be modeled using a relational database and how SQL can be used to store, retrieve, analyze, and manage data efficiently.

---

## 2. Project Objectives

The main objectives of this project are:

- Design a structured relational database for a food delivery platform.
- Identify entities, attributes, relationships, and cardinalities.
- Apply normalization principles to reduce data redundancy.
- Implement primary keys, foreign keys, UNIQUE constraints, and CHECK constraints.
- Store and manage realistic sample data.
- Write SQL queries for filtering, sorting, aggregation, grouping, and analysis.
- Use different types of JOINs and subqueries to retrieve related information.
- Create database Views for reusable queries.
- Implement Stored Procedures for parameterized operations.
- Implement Stored Functions for reusable calculations and classifications.
- Demonstrate indexing and query analysis using `EXPLAIN`.
- Apply basic query optimization techniques.

---

## 3. Database Design

The database follows a relational database design approach.

The system contains the following 10 tables:

1. `customers`
2. `delivery_partners`
3. `restaurants`
4. `addresses`
5. `food_items`
6. `orders`
7. `order_items`
8. `payments`
9. `deliveries`
10. `reviews`

The database uses primary keys to uniquely identify records and foreign keys to maintain relationships between related tables.

An EER diagram is included in the project to visually represent the database structure and relationships.

---

## 4. Database Tables

The database consists of 10 interconnected tables:

|         Table        | Description                                                                                         |
|----------------------|-----------------------------------------------------------------------------------------------------|
| `customers`          | Stores customer account and contact information.                                                    |
| `delivery_partners`  | Stores delivery partner information and availability status.                                        |
| `restaurants`        | Stores restaurant details such as name, address, city, phone, and rating.                           |
| `addresses`          | Stores delivery addresses associated with customers.                                                |
| `food_items`         | Stores food items offered by restaurants, including price, category, and availability.              |
| `orders`             | Stores customer orders, including restaurant, delivery address, order status, and total amount.     |
| `order_items`        | Stores individual food items included in each order along with quantity and order-time price.       |
| `payments`           | Stores payment details associated with orders, including payment method, status, date, and amount.  |
| `deliveries`         | Stores delivery assignments and delivery status for orders.                                         |
| `reviews`            | Stores customer ratings and reviews associated with restaurants and orders.                         |
------------------------------------------------------------------------------------------------------------------------------

![Database Tables](Screenshots/01_database_tables.png)

---

## 5. Relationships

The main relationships between the tables are:

- One customer can have multiple addresses.
- One customer can place multiple orders.
- One restaurant can have multiple food items.
- One restaurant can receive multiple orders.
- One address can be associated with multiple orders.
- One order can contain multiple order items.
- One food item can appear in multiple order items.
- One order can have one payment.
- One order can have one delivery.
- One delivery partner can handle multiple deliveries.
- One customer can write multiple reviews.
- One restaurant can receive multiple reviews.
- An order can have zero or one review.

---

## 6. Technologies Used

- **Database:** MySQL
- **Query Language:** SQL
- **Database Design Tool:** MySQL Workbench
- **Version Control:** Git and GitHub
- **Documentation:** Markdown

---

## 7. SQL Concepts Used

The project demonstrates the following SQL concepts:

### Basic SQL
- `SELECT`
- `WHERE`
- `ORDER BY`
- `LIMIT`
- Column aliases using `AS`

### Aggregate Functions
- `COUNT()`
- `SUM()`
- `AVG()`
- `MIN()`
- `MAX()`

### Grouping and Filtering
- `GROUP BY`
- `HAVING`

### Joins
- `INNER JOIN`
- `LEFT JOIN`
- Multiple-table joins

![Join and Aggregation](Screenshots/02_complex_join_and_aggregation.png)

### Subqueries
- Single-row subqueries
- `IN` subqueries
- `NOT IN` subqueries
- Nested subqueries

### Conditional Logic
- `CASE`
- Conditional classification and custom sorting

![Case Expression](Screenshots/03_case_expression.png)

### Database Views
- Creating and querying reusable Views

### Stored Programs
- Stored Procedures with input parameters
- Stored Functions with return values

### Database Constraints
- Primary Key
- Foreign Key
- `UNIQUE`
- `NOT NULL`
- `CHECK`
- `DEFAULT`

### Performance and Query Analysis
- Index creation
- `SHOW INDEX`
- `EXPLAIN`
- Basic query optimization

---

## 8. Views

The project includes three database Views to simplify frequently used queries and provide reusable summaries of related data.

### 8.1 `customer_order_details`

Provides customer information along with their order details, including:

- Order ID
- Customer name
- Order status
- Total order amount

This View simplifies retrieving customer-wise order information without repeatedly writing the underlying JOIN query.

### 8.2 `restaurant_performance`

Provides an order and revenue summary for each restaurant, including:

- Restaurant ID
- Restaurant name
- Total number of orders
- Total revenue

This View can be used to analyze restaurant-level order activity and revenue.

### 8.3 `customer_spending_summary`

Provides a summary of customer ordering and spending activity, including:

- Customer ID
- Customer name
- Total number of orders
- Total order amount

This View can be used to analyze customer order and spending patterns.

![View](Screenshots/04_views.png)

---

## 9. Stored Procedures

The project includes two Stored Procedures that accept a customer ID as an input parameter and retrieve customer-related order information.

### 9.1 `get_customer_orders`

Retrieves all orders placed by a specific customer.

**Input parameter:**
- `p_customer_id` - Customer ID

This Procedure demonstrates the use of input parameters and parameterized data retrieval.

### 9.2 `get_customer_order_details`

Retrieves detailed order information for a specific customer, including:

- Order ID
- Customer name
- Order status
- Total order amount
- Order date

This Procedure demonstrates the use of input parameters together with an `INNER JOIN` between the `orders` and `customers` tables.

![Stored Procedure](Screenshots/05_stored_procedures.png)

---

## 10. Stored Functions

The project includes two Stored Functions.

### 10.1 `get_order_category`

Accepts an order's total amount and returns a category based on the order value:

- `High` - Rs. 500 or more
- `Medium` - Rs. 300 or more but less than Rs. 500
- `Low` - less than Rs. 300

This Function demonstrates reusable conditional logic using `CASE`.

![Stored Function](Screenshots/06_stored_functions.png)

### 10.2 `get_sum`

Accepts two integer values and returns their sum.

This Function was created to demonstrate the basic structure and working of a MySQL Stored Function, including input parameters, a return type, and the `RETURN` statement.

---

## 11. Indexing and Query Optimization

The project demonstrates basic database performance analysis using indexes and the `EXPLAIN` statement.

### Indexing

An index was created on the `availability_status` column of the `food_items` table.

The index can help MySQL locate food items based on their availability without necessarily scanning the entire table.

The project also uses `SHOW INDEX` to inspect the indexes defined on the tables.

![Index and EXPLAIN](Screenshots/07_index_and_explain.png)

### EXPLAIN

The `EXPLAIN` statement was used to analyze how MySQL executes SQL queries.

It was used to examine:

- Access type
- Possible indexes
- Selected index
- Estimated rows
- Filtering information

The project demonstrates that an index is not necessarily used for every query. MySQL's optimizer determines whether using an index is beneficial based on the query and available data.

![Index and EXPLAIN](Screenshots/08_index_and_explain.png)

### Query Optimization

Basic query optimization was demonstrated by selecting only the columns required by a query instead of using `SELECT *`.

For example, instead of retrieving all columns:

SELECT * FROM food_items;

specific columns can be selected:

SELECT name, price, category
FROM food_items;

This can reduce the amount of unnecessary data retrieved, although the execution plan may remain unchanged for a small dataset.

![Query Optimization](Screenshots/09_query_optimization.png)

![Query Optimization](Screenshots/10_query_optimization.png)

---

## 12. How to Run the Project

Follow the steps below to set up and execute the database.

### Step 1: Install MySQL

Install MySQL Server and MySQL Workbench on your system.

### Step 2: Open MySQL Workbench

Open MySQL Workbench and connect to your MySQL server.

### Step 3: Execute the SQL Files in Order

Run the SQL files in the following sequence:

1. `database_creation.sql`
2. `table_creation.sql`
3. `add_constraints.sql`
4. `data_insertion.sql`
5. `sql_queries.sql`
6. `advanced_sql.sql`
7. `performance_and_query_optimization.sql`

The files should be executed in this order because later files depend on the database objects and data created by earlier files.

### Step 4: Verify the Database

After executing the scripts, select the database and verify that all 10 tables, sample data, Views, Stored Procedures, Stored Functions, and indexes have been created successfully.

### Step 5: Run Individual Queries

The queries in `sql_queries.sql` can be executed individually to explore the database and analyze the stored data.

The Views, Stored Procedures, Stored Functions, and performance-related queries can also be executed separately after the required database objects have been created.

---

## 13. Project Structure

```text
Food-Delivery-Database-System/
|    
|----- Database/
|        |
|        |----- database_design.sql
|        |----- 01_database_creation.sql
|        |----- 02_table_creation.sql
|        |----- 03_add_constraints.sql
|        |----- 04_data_insertion.sql
|        |----- 05_sql_queries.sql
|        |----- 06_advanced_sql.sql
|        |----- 07_performance_and_query_optimization.sql
|        |----- final_project_organization.sql
|
|----- Screenshots/
|           |
|           |----- 01_database_tables.png
|           |----- 02_complex_join_and_aggregation.png
|           |----- 03_case_expression.png
|           |----- 04_views.png
|           |----- 05_stored_procedures.png
|           |----- 06_stored_functions.png
|           |----- 07_index_and_explain.png
|           |----- 08_index_and_explain.png
|           |----- 09_query_optimization.png
|           |----- 10_query_optimization.png
|
|----- EER_diagram.pdf
|----- EER_diagram.png
|
|
|----- README.md
```

File Description:

```text
database_design.sql - Database requirements, entities, relationships, cardinality, normalization, and design decisions.
01_database_creation.sql - Creates the database.
02_table_creation.sql - Creates all 10 tables.
03_add_constraints.sql - Adds required database constraints.
04_data_insertion.sql - Inserts sample data.
05_sql_queries.sql - Contains SQL queries for data retrieval, analysis, and reporting.
06_advanced_sql.sql - Contains Views, Stored Procedures, and Stored Functions.
07_performance_and_query_optimization.sql - Contains indexes, EXPLAIN, and query optimization work.
final_project_organization.sql - This file provides an overview of the "SQL files" in this project and the recommended execution order.

EER_diagram.pdf - Visual representation of the database structure and relationships.
EER_diagram.png - Visual representation of the database structure and relationships.

README.md - Project documentation.
```

---

## 14. EER Diagram

The EER (Enhanced Entity-Relationship) Diagram provides a visual representation of the database structure, including:

- Entities
- Attributes
- Primary keys
- Foreign keys
- Relationships
- Cardinalities

The complete EER diagram is available in:
![EER Diagram](EER_diagram.png)

The complete PDF version is also available in the repository:
`EER_diagram.pdf`

---

## 15. Project Summary

This project demonstrates the design and implementation of a relational database for a simplified food delivery platform using MySQL.

It covers the complete database development process, including requirements analysis, database design, table creation, constraints, data insertion, SQL querying, Views, Stored Procedures, Stored Functions, indexing, query analysis using `EXPLAIN`, and basic query optimization.

The project is structured to demonstrate practical SQL and relational database concepts through a realistic business scenario.

---



