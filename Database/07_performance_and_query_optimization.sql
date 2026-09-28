-- * Indexing

-- Suppose our customers table contains thousands or millions of customers.
-- If we execute :-
SELECT *
FROM customers
WHERE email = 'avinashp.mca24@nitp.ac.in';
-- Without an appropriate index, MySQL may need to examine many rows to find the matching email.

-- An index is a data structure that helps MySQL find or retrieve matching rows more efficiently, especially when frequently searching/filtering/joining/sorting on a column.
-- or especially when a column is frequently used for searching, filtering, joining, or sorting.

-- Simple analogy
-- Think about a physical book.

-- Without an index :-
-- Find every mention of the word Database. - you may have to scan page by page.

-- With an index :-
-- Database → Pages 25, 48, 103... - you can jump closer to what you need.

-- An index generally does not change the result of your query.
-- It is mainly about how efficiently MySQL finds the data.
-- For example :-
SELECT *
FROM orders
WHERE customer_id = 1;
-- and
SELECT *
FROM orders
WHERE customer_id = 1;
-- return the same data whether an index exists or not.
-- The difference can be how much work MySQL needs to do internally.

-- syntax :-
-- CREATE INDEX index_name
-- ON table_name(column_name);

-- to remove an already existing index from a table
-- DROP INDEX index_name
-- ON table_name;

-- to see existing indexes of a table
-- SHOW INDEX FROM table_name;

-- 1. Let's create a simple index on availability_status of food_items table
SELECT * FROM food_items;

CREATE INDEX idx_food_availability_status
ON food_items(availability_status);

DROP INDEX idx_food_availability_status
ON food_items;

SHOW INDEX FROM food_items;

-- We'll look at the indexes MySQL already created automatically because of things like PRIMARY KEY, FOREIGN KEY and UNIQUE constraints, 
-- and then we'll create our first additional index.
-- Index_type : BTREE, BTREE is the index structure MySQL commonly uses to efficiently search and organize indexed values.
-- Indexes can exist automatically because of keys/constraints, while we can also explicitly create additional indexes when they are useful.

-- ** EXPLAIN

-- EXPLAIN shows how MySQL plans to execute a query.
-- syntax :-
-- EXPLAIN SQL_Query with semi-colon
-- It doesn't execute the query in the normal way. Instead, it shows MySQL's plan for how it intends to retrieve the data.
-- focus on just these four things in the output :-
-- type -> the general access method
-- possible_keys -> Indexes that MySQL considers possible.
-- key -> which index MySQL plans to use
-- rows -> estimated number of rows MySQL expects to examine

SELECT * FROM food_items WHERE availability_status = 1;
EXPLAIN SELECT * FROM food_items WHERE availability_status = 1;

-- An index does not mean : "MySQL will always use the index."
-- Instead an index gives MySQL an additional option, and the MySQL optimizer decides whether using it is worthwhile.
-- key = NULL means no index was actually chosen for this query execution plan.

SELECT * FROM food_items WHERE availability_status = 0;
EXPLAIN SELECT * FROM food_items WHERE availability_status = 0;

-- Look at :-
-- type = ref
-- possible_keys = idx_food_availability_status
-- key           = idx_food_availability_status, 
-- This time key is not NULL, that means MySQL actually choose and used your index for this query.
-- rows = 1
-- MySQL estimates that it needs to access only 1 row.

SELECT * FROM food_items;
EXPLAIN SELECT * FROM food_items;

-- INDEX : It helps MySQL potentially retrieve data more efficiently.
-- EXPLAIN : It shows MySQL's planned approach for executing a query.
-- possible_keys : Indexes that MySQL considers possible.
-- key : The index MySQL actually chooses to use; NULL means none was chosen.

-- An index doesn't guarantee better performance, especially on a very small table.
-- An index doesn't necessarily improve every query. The MySQL optimizer decides whether to use it. 
-- When a condition is selective, such as searching for the one unavailable food item among many available items, MySQL may choose the index.

-- *** Query Optimization

-- Query optimization means improving a SQL query so that it can retrieve the required result efficiently while producing the same output.

-- For example, suppose we write :-
SELECT *
FROM food_items
WHERE availability = 1;

-- If we only need the food name and price, this is better :-
SELECT name,price
FROM food_items
WHERE availability = 1;
-- Because we're asking MySQL for only the columns we actually need instead of every column.

-- For Query Optimization there are some practical rules we should know :-

-- RULE1 : Avoid unnecessary SELECT *
-- Instead of :
SELECT * FROM orders;

-- prefer, when we don't need every column :
SELECT order_id,customer_id,status,total_amount FROM orders;

-- RULE2 : Filter data as early as possible
-- Instead of joining a large amount of data and filtering afterward, apply appropriate conditions in the query so fewer rows need to be processed.

-- For example :
SELECT * FROM orders;
SELECT * FROM customers;

SELECT ODR.order_id as order_id,CTR.name as customer_name,ODR.total_amount as total_amount,ODR.status as status
FROM orders as ODR
INNER JOIN customers as CTR
ON ODR.customer_id=CTR.customer_id
WHERE ODR.status = 'Delivered';
-- Here we're specifically requesting delivered orders rather than retrieving every order.

-- RULE3 : Use indexes for frequently searched columns

-- For example :
CREATE INDEX idx_food_availability_status
ON food_items(availability_status);
-- An index can help when the query frequently searches a column and the condition is selective enough for the MySQL optimizer to benefit from it.

-- RULE4 : Use EXPLAIN

-- Before/after optimization, we can inspect the execution plan :
EXPLAIN SELECT name,price FROM food_items WHERE availability_status = 0;
-- This helps us to understand whether MySQL is using an index and how many rows it expects to examine.

-- 1. Optimize the below mentioned query and inspect the execution plan before and after optimization
SELECT * FROM food_items;

-- before optimization
SELECT * FROM food_items WHERE availability_status = 1 ORDER BY price ASC;
EXPLAIN SELECT * FROM food_items WHERE availability_status = 1 ORDER BY price ASC;

-- after optimization
SELECT name,price,category FROM food_items WHERE availability_status = 1 ORDER BY price ASC;
EXPLAIN SELECT name,price,category FROM food_items WHERE availability_status = 1 ORDER BY price ASC;

-- So the optimization mainly reduces the amount of data returned/transferred, even if the execution plan doesn't visibly change.
-- And because your table has only 15 rows, the difference will be extremely small.

-- A query can be better written without necessarily producing a different EXPLAIN plan.
-- EXPLAIN is about the execution strategy, not a simple "good query / bad query" score.

-- An optimization doesn't necessarily change the EXPLAIN output.

-- 2. Efficiency via indexes that MySQL already created automatically on particular columns of the table that have PRIMARY KEY, FOREIGN KEY, or UNIQUE constraint
SELECT * FROM customers;

SHOW INDEX FROM  customers;

SELECT * FROM customers WHERE email = "avinashp.mca24@nitp.ac.in";
EXPLAIN SELECT * FROM customers WHERE email = "avinashp.mca24@nitp.ac.in";
-- This can potentially use an index on email.








