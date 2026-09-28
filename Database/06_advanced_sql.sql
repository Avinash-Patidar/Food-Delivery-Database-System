-- * Views in SQL

-- A View doesn't normally store a separate copy of the data or another table data.
-- It stores the SQL definition/query, and when you query the View, MySQL uses that definition/query to produce the result.

-- 1. Create a view named customer_order_details, It should contain : order_id,status,total_amount,customer_name
SELECT * FROM orders;
SELECT * FROM customers;

SELECT ODR.order_id as order_id,CTR.name as customer_name,ODR.status as status,ODR.total_amount as total_amount
FROM orders as ODR
INNER JOIN customers as CTR
ON ODR.customer_id=CTR.customer_id;

CREATE VIEW customer_order_details as
SELECT ODR.order_id as order_id,CTR.name as customer_name,ODR.status as status,ODR.total_amount as total_amount
FROM orders as ODR
INNER JOIN customers as CTR
ON ODR.customer_id=CTR.customer_id;

SELECT * FROM customer_order_details;

-- We created a reusable database object :
-- customers + orders
--      	↓
-- customer_order_details
--          ↓
-- SELECT * FROM customer_order_details;
-- Instead of rewriting the JOIN every time, we can now query the View directly.

-- 2. Create a view named restaurant_performance, It should show : restaurant_id,restaurant_name,total_orders,total_revenue
SELECT * FROM orders;
SELECT * FROM restaurants;

SELECT RTS.restaurant_id as restaurant_id,RTS.name as restaurant_name,COUNT(ODR.order_id) as total_orders,SUM(ODR.total_amount) as total_revenue 
FROM orders as ODR
INNER JOIN restaurants as RTS
ON ODR.restaurant_id=RTS.restaurant_id
GROUP BY RTS.restaurant_id,RTS.name;

CREATE VIEW restaurant_performance as
SELECT RTS.restaurant_id as restaurant_id,RTS.name as restaurant_name,COUNT(ODR.order_id) as total_orders,SUM(ODR.total_amount) as total_revenue 
FROM orders as ODR
INNER JOIN restaurants as RTS
ON ODR.restaurant_id=RTS.restaurant_id
GROUP BY RTS.restaurant_id,RTS.name;

SELECT * FROM restaurant_performance;

SELECT * FROM restaurant_performance WHERE total_revenue > 400;

-- 3. Create a view named customer_spending_summary, It should contain : customer_id,customer_name,total_orders,total_order_amount
SELECT * FROM orders;
SELECT * FROM customers;

SELECT CTR.customer_id as customer_id,CTR.name as customer_name,COUNT(ODR.order_id) as total_orders,SUM(ODR.total_amount) as total_order_amount 
FROM orders as ODR
INNER JOIN customers as CTR
ON ODR.customer_id=CTR.customer_id
GROUP BY CTR.customer_id,CTR.name;

CREATE VIEW customer_spending_summary as
SELECT CTR.customer_id as customer_id,CTR.name as customer_name,COUNT(ODR.order_id) as total_orders,SUM(ODR.total_amount) as total_order_amount 
FROM orders as ODR
INNER JOIN customers as CTR
ON ODR.customer_id=CTR.customer_id
GROUP BY CTR.customer_id,CTR.name;

SELECT * FROM customer_spending_summary;

-- ** Stored Procedures

-- We already know normal SQL queries. A Stored Procedure is essentially a saved SQL program that you can execute whenever you need it.
-- Think of it roughly like a function in C++.
-- Function Definition
-- data_type function_name(parameters){}
-- Function Calling
-- function_name(arguments);

-- In MySQL :-
-- DELIMITER //
-- CREATE PROCEDURE procedure_name(IN parameter_name data_type)
-- BEGIN
--      SQL query with semi-colon
-- END
-- // DELIMITER ;

-- CALL procedure_name(arguments);
-- A procedure can also accept parameters, which makes it much more useful.

-- CREATE PROCEDURE → creates a stored procedure
-- IN → accepts an input parameter
-- BEGIN ... END → contains the procedure's SQL statements
-- CALL → executes the procedure
-- DROP PROCEDURE → removes it
-- DELIMITER → temporarily changes the statement delimiter so MySQL can correctly read the procedure definition

-- To delete an already existing Stored Procedure in MySQL :-
DROP PROCEDURE procedure_name;

-- For example, if your procedure is named get_customer_orders :-
DROP PROCEDURE get_customer_orders;

-- Safer version, If you're not sure whether the procedure exists :-
DROP PROCEDURE IF EXISTS get_customer_orders;

-- 1. Create a procedure that shows all orders of a particular customer.
-- Create : Procedure name : get_customer_orders, Parameter : customer_id
-- For example:
-- CALL get_customer_orders(1);
-- should show the orders placed by customer 1.

SELECT * FROM orders;
SELECT * FROM orders WHERE customer_id = 1;

-- without parameter
DELIMITER //
CREATE PROCEDURE get_customer_orders()
BEGIN
     SELECT * FROM orders WHERE customer_id = 1;
END 
// DELIMITER ;

CALL get_customer_orders();

DROP PROCEDURE get_customer_orders;

-- with parameter
DELIMITER //
CREATE PROCEDURE get_customer_orders(IN p_customer_id INT)
BEGIN
     SELECT * FROM orders WHERE customer_id = p_customer_id;
END 
// DELIMITER ;

CALL get_customer_orders(1);

DROP PROCEDURE get_customer_orders;

-- 2. Create a procedure named get_customer_order_details, It should accept a parameter p_customer_id and return order_id,customer_name,status,total_amount,order_date
SELECT * FROM orders;
SELECT * FROM customers;

SELECT ODR.order_id as order_id,CTR.name as customer_name,ODR.status as status,ODR.total_amount as total_amount,ODR.order_date as order_date
FROM orders as ODR
INNER JOIN customers as CTR
ON ODR.customer_id=CTR.customer_id
WHERE CTR.customer_id = 1;

-- without parameter
DELIMITER //
CREATE PROCEDURE get_customer_order_details()
BEGIN
     SELECT ODR.order_id as order_id,CTR.name as customer_name,ODR.status as status,ODR.total_amount as total_amount,ODR.order_date as order_date
     FROM orders as ODR
	 INNER JOIN customers as CTR
	 ON ODR.customer_id=CTR.customer_id
     WHERE CTR.customer_id = 1;
END
// DELIMITER ;

CALL get_customer_order_details();

DROP PROCEDURE get_customer_order_details;

-- with parameter
DELIMITER //
CREATE PROCEDURE get_customer_order_details(IN p_customer_id INT)
BEGIN
     SELECT ODR.order_id as order_id,CTR.name as customer_name,ODR.status as status,ODR.total_amount as total_amount,ODR.order_date as order_date
     FROM orders as ODR
	 INNER JOIN customers as CTR
	 ON ODR.customer_id=CTR.customer_id
     WHERE CTR.customer_id = p_customer_id;
END
// DELIMITER ;

CALL get_customer_order_details(1);

DROP PROCEDURE get_customer_order_details;

-- Our procedure is not automatically better than the original query just because it's a procedure.
-- The advantage is reusability : the SQL logic is stored in the database and can be executed repeatedly with different parameters.

-- *** Stored Functions

-- syntax :-
-- DELIMITER //
-- CREATE FUNCTION function_name(parameter_name data_type)
-- RETURNS data_type
-- DETERMINISTIC
-- BEGIN
--     DECLARE variable_name data_type;
--     SET variable_name = value;
--     RETURN variable_name;
-- END
-- // DELIMITER ;

-- SELECT function_name(arguments) as alias/column_name;

-- | Keyword           | One-line meaning                                                                                                     |
-- | ----------------- | -------------------------------------------------------------------------------------------------------------------- |
-- | `CREATE FUNCTION` | Creates a new Stored Function in MySQL.                                                                              |
-- | `IN`              | Specifies an input parameter passed to the function. *(Explicit `IN` is optional in MySQL function parameters.)*     |
-- | `RETURNS`         | Specifies the data type of the value the function will return.                                                       |
-- | `DETERMINISTIC`   | Tells MySQL that the function returns the same result for the same input values.                                     |
-- | `BEGIN`           | Marks the beginning of the function's body.                                                                          |
-- | `DECLARE`         | Declares a local variable inside the function.                                                                       |
-- | `SET`             | Assigns a value to a variable or expression.                                                                         |
-- | `CASE`            | Performs conditional logic, similar to `if-else` in C++.                                                             |
-- | `WHEN`            | Specifies a condition inside a `CASE` expression.                                                                    |
-- | `THEN`            | Specifies the result when the corresponding `WHEN` condition is true.                                                |
-- | `ELSE`            | Specifies the result when none of the `WHEN` conditions are true.                                                    |
-- | `END`             | Marks the end of the `CASE` or function body, depending on where it appears.                                         |
-- | `RETURN`          | Sends the calculated value back from the function.                                                                   |
-- | `DELIMITER`       | Temporarily changes the SQL statement delimiter so MySQL can correctly read the multi-statement function definition. |

-- In MySQL Stored Functions we do not write IN for function parameters.
-- For example, this is correct :-
-- CREATE FUNCTION get_sum(num1 INT,num2 INT)
-- We should not write :-
-- CREATE FUNCTION get_sum(IN num1 INT,IN num2 INT)

-- To delete an already existing Stored Function in MySQL :-
DROP FUNCTION function_name;

-- For example, if your function is named get_order_category :-
DROP FUNCTION get_order_category;

-- Safer version, If you're not sure whether the function exists :-
DROP FUNCTION IF EXISTS get_order_category;

-- 1. Create a MySQL stored function named get_order_category that accepts : p_total_amount DECIMAL(10,2) and returns : VARCHAR(20), 
-- Use CASE Expression inside the function as a variable value
DELIMITER //
CREATE FUNCTION get_order_category(p_total_amount DECIMAL(10,2))
RETURNS VARCHAR(20)
DETERMINISTIC
BEGIN
     DECLARE result VARCHAR(20);
	 SET result =
        CASE
             WHEN p_total_amount >= 500 THEN 'High'
             WHEN p_total_amount >= 300 THEN 'Medium'
             ELSE 'Low'
	    END;
     RETURN result;
END 
// DELIMITER ;

SELECT get_order_category(600) as order_category;
SELECT get_order_category(400) as order_category;
SELECT get_order_category(100) as order_category;

DROP FUNCTION get_order_category;

-- The function returns a value, so we can use it directly inside a query :-
SELECT order_id,
       total_amount,
       get_order_category(total_amount) as order_category
FROM orders;
-- This is where Stored Functions become particularly useful.
-- Here the function receives a value and returns a value.

-- 2. Calculate sum of two integers that are passed two the function parameter and return their sum (this is not related to our database)
DELIMITER //
CREATE FUNCTION get_sum(num1 INT,num2 INT)
RETURNS INT
DETERMINISTIC
BEGIN
     DECLARE sum INT;
	 SET sum = num1 + num2;
     RETURN sum;
END 
// DELIMITER ;

SELECT get_sum(2,3) as sum_of_two_numbers;

DROP FUNCTION get_sum;

-- In MySQL :-
-- Stored Procedure parameters can use IN, OUT, or INOUT.
-- Stored Procedure : IN explicitly specifies an input parameter.

-- Stored Function parameters are implicitly input parameters, so IN is not specified.
-- Stored Function : parameters are automatically input parameters, IN is not written.

-- |                  | Procedure                     | Function                  |
-- | ---------------- | -------------------------     | ---------------           |
-- | Input parameter  | `IN parameter_name INT`       | `parameter_name INT`      |
-- | Output parameter | `OUT parameter_name INT`      | ❌ Not supported          |
-- | Input + output   | `INOUT parameter_name INT`    | ❌ Not supported          |

-- In MySQL :-
-- | Stored Procedure                 | Stored Function                                     |
-- | -------------------------------- | --------------------------------------------------- |
-- | Called using `CALL`              | Used inside SQL expressions                         |
-- | May or may not return a value    | Must return one value                               |
-- | Can perform multiple operations  | Usually designed for one calculation/transformation |
-- | Example: get a customer's orders | Example: classify an order amount                   |

-- Procedure → performs an operation
CALL get_customer_order_details(1);

-- Function → returns a value
SELECT get_order_category(600) as order_category;



