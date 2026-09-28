-- * SELECT,Clauses - WHERE,LIMIT,ORDER BY

-- 1. display all customers
SELECT * FROM customers;

-- 2. display only customers names and emails
SELECT name,email FROM customers;

-- 3. find customers from a particular email
SELECT * FROM customers WHERE email="avinashp.mca24@nitp.ac.in";

-- 4. find customers whose names start with R
SELECT * FROM customers WHERE name LIKE 'R%';

-- 5. display restaurants with rating 4.5 or higher
SELECT * FROM restaurants WHERE rating >= 4.5;

-- 6. display the 3 most expensive food items
SELECT * FROM food_items ORDER BY price DESC LIMIT 3;

-- 7. find all available food items whose price is less than Rupees 200/-,and display them from cheapest to most expensive
SELECT * FROM food_items WHERE availability_status = 1 AND price < 200 ORDER BY price ASC;

-- 8. find all food items belonging to the South Indian category, and display them from the highest price to the lowest price
SELECT * FROM food_items WHERE category = "South Indian" ORDER BY price DESC;

-- 9. find the 3 cheapest food items that are currently available
SELECT * FROM food_items WHERE availability_status = 1 ORDER BY price ASC LIMIT 3;

-- ** Aggregate Functions,Clauses - GROUP BY,HAVING

-- 1. Find the total number of food items available in the food_items table
SELECT COUNT(food_id) as total_available_foods FROM food_items WHERE availability_status = 1;

-- 2. Find the total value of all food items currently available
SELECT SUM(price) as total_price FROM food_items WHERE availability_status = 1;

-- 3. Find the average price of all available food items
SELECT AVG(price) as average_price FROM food_items WHERE availability_status = 1;

-- 4. Find the lowest price among all available food items
SELECT MIN(price) as minimum_price FROM food_items WHERE availability_status = 1;

-- 5. Find the highest price among all available food items
SELECT MAX(price) as maximum_price FROM food_items WHERE availability_status = 1;

-- 6. Find the number of food items in each category
SELECT category,COUNT(food_id) as total_food_items FROM food_items GROUP BY category;

-- 7. Find the number of food items available in each category
SELECT category,COUNT(food_id) as available_food_items FROM food_items WHERE availability_status = 1 GROUP BY category;

-- 8. Find the total price of available food items for each category
SELECT category,SUM(price) as total_price_of_available_food_items FROM food_items WHERE availability_status = 1 GROUP BY category;

-- 9. Find the average price of available food items for each category
SELECT category,AVG(price) as average_price_of_available_food_items FROM food_items WHERE availability_status = 1 GROUP BY category;

-- 10. Find categories whose average price of available food items is greater than rupees 150
SELECT category,AVG(price) as average_price_of_available_food_items 
FROM food_items 
WHERE availability_status = 1 
GROUP BY category 
HAVING average_price_of_available_food_items > 150;

-- 11. Find categories that have more than 2 available food items
SELECT category,COUNT(food_id) as total_available_food_items FROM food_items WHERE availability_status = 1 GROUP BY category HAVING total_available_food_items > 2;

-- *** JOINs in SQL

-- 1. Display each food item along with the name of the restaurant that offers it
SELECT * FROM food_items;
SELECT * FROM restaurants;

SELECT FI.name as food_item_name,RTS.name as restaurant_name
FROM food_items as FI
INNER JOIN restaurants as RTS
ON FI.restaurant_id=RTS.restaurant_id;

-- 2. Display the customer name and their order ID for every order
SELECT * FROM customers;
SELECT * FROM orders;

SELECT CTR.name as customer_name,ODR.order_id as order_id
FROM customers as CTR
INNER JOIN orders as ODR
ON CTR.customer_id=ODR.customer_id;

-- 3. Display the order ID,customer name,and restaurant name for every order
SELECT * FROM orders;
SELECT * FROM customers;
SELECT * FROM restaurants;

SELECT ODR.order_id as order_id,CTR.name as customer_name,RTS.name as restaurant_name
FROM orders as ODR
INNER JOIN customers as CTR
ON ODR.customer_id=CTR.customer_id

INNER JOIN restaurants as RTS
ON ODR.restaurant_id=RTS.restaurant_id;

-- 4. Display the order ID,customer name,restaurant name,and order status for orders whose status is Delivered
SELECT * FROM orders;
SELECT * FROM customers;
SELECT * FROM restaurants;

SELECT ODR.order_id as order_id,ODR.status as order_status,CTR.name as customer_name,RTS.name as restaurant_name
FROM orders as ODR
INNER JOIN customers as CTR
ON ODR.customer_id=CTR.customer_id

INNER JOIN restaurants as RTS
ON ODR.restaurant_id=RTS.restaurant_id

WHERE ODR.status = "Delivered";

-- 5. Display the food item name,restaurant name,and food price for every food item,sorted from highest price to lowest price
SELECT * FROM food_items;
SELECT * FROM restaurants;

SELECT FI.name as food_item_name,RTS.name as restaurant_name,FI.price as food_item_price
FROM food_items as FI
INNER JOIN restaurants as RTS
ON FI.restaurant_id=RTS.restaurant_id

ORDER BY FI.price DESC;

-- 6. Display the customer name,order ID,order status,and total amount for all orders where the total amount is greater than rupees 300
SELECT * FROM customers;
SELECT * FROM orders;

SELECT CTR.name as customer_name,ODR.order_id as order_id,ODR.status as order_status,ODR.total_amount as total_amount
FROM customers as CTR
INNER JOIN orders as ODR
ON CTR.customer_id=ODR.customer_id

WHERE ODR.total_amount > 300;

-- 7. Find the total number of orders placed by each customer
SELECT * FROM customers;
SELECT * FROM orders;

-- approach first
-- (for this particular query, grouping by CTR.name works because our sample customer names are unique.
-- But in real database, names are not guaranteed to be unique,so the second approach is safer)
SELECT CTR.name as customer_name,COUNT(ODR.order_id) as total_orders
FROM customers as CTR
INNER JOIN orders as ODR
ON CTR.customer_id=ODR.customer_id

GROUP BY CTR.name;

-- approach second
-- (this prevents two different customers with the same name from being combined into one group)
SELECT CTR.customer_id,CTR.name as customer_name,COUNT(ODR.order_id) as total_orders
FROM customers as CTR
INNER JOIN orders as ODR
ON CTR.customer_id=ODR.customer_id

GROUP BY CTR.customer_id,CTR.name;

-- 8. Find the total number of orders placed at each restaurant
SELECT * FROM orders;
SELECT * FROM restaurants;

SELECT RTS.restaurant_id as restaurant_id,RTS.name as restaurant_name,COUNT(ODR.order_id) as total_orders
FROM orders as ODR
INNER JOIN restaurants as RTS
ON ODR.restaurant_id=RTS.restaurant_id

GROUP BY RTS.restaurant_id,RTS.name;

-- 9. Find the total order amount generated by each restaurant
SELECT * FROM orders;
SELECT * FROM restaurants;

SELECT RTS.restaurant_id as restaurant_id,RTS.name as restaurant_name,COUNT(ODR.order_id) as total_order,SUM(ODR.total_amount) as total_order_amount
FROM orders as ODR
INNER JOIN restaurants as RTS
ON ODR.restaurant_id=RTS.restaurant_id

GROUP BY RTS.restaurant_id,RTS.name;

-- 10. Find restaurants whose total order amount is greater than rupees 500
SELECT * FROM orders;
SELECT * FROM restaurants;

SELECT RTS.restaurant_id as restaurant_id,RTS.name as restaurant_name,COUNT(ODR.order_id) as total_order,SUM(ODR.total_amount) as total_order_amount
FROM orders as ODR
JOIN restaurants as RTS
ON ODR.restaurant_id=RTS.restaurant_id

GROUP BY RTS.restaurant_id,RTS.name
HAVING total_order_amount > 500;

-- 11. Display every customer and their order ID. Include customers who have placed no orders as well
SELECT * FROM customers;
SELECT * FROM orders;

SELECT CTR.name as customer_name,ODR.order_id as order_id
FROM customers as CTR
LEFT JOIN orders as ODR
ON CTR.customer_id=ODR.customer_id;

-- 12. Display every restaurant along with its orders. Include restaurants that have received no orders as well
SELECT * FROM restaurants;
SELECT * FROM orders;

SELECT RTS.name as restaurant_name,ODR.order_id as order_id,ODR.status as order_status
FROM restaurants as RTS
LEFT JOIN orders as ODR
ON RTS.restaurant_id=ODR.restaurant_id;

-- 13. Display every customer along with the number of orders they have placed. Include customers who have placed no orders as well
SELECT * FROM customers;
SELECT * FROM orders;

SELECT CTR.customer_id as customer_id,CTR.name as customer_name,COUNT(ODR.order_id) as total_orders
FROM customers as CTR
INNER JOIN orders as ODR
ON CTR.customer_id=ODR.customer_id
GROUP BY CTR.customer_id,CTR.name;

-- (multiple-table joins : join more than 2 tables)
-- 14. Display the following for every order : order_id, order_status, total_amount, customer_name, restaurant_name
SELECT * FROM orders;
SELECT * FROM customers;
SELECT * FROM restaurants;

SELECT ODR.order_id as order_id,ODR.status as order_status,ODR.total_amount as total_amount,CTR.name as customer_name,RTS.name as restaurant_name
FROM orders as ODR
INNER JOIN customers as CTR
ON ODR.customer_id=CTR.customer_id

INNER JOIN restaurants as RTS
ON ODR.restaurant_id=RTS.restaurant_id;

-- 15. Display each food item that was ordered, along with the order and customer details, display order_id,customer_name,food_item_name,quantity,price
SELECT * FROM customers;
SELECT * FROM food_items;
SELECT * FROM orders;
SELECT * FROM order_items;

SELECT ODR.order_id as order_id,CTR.name as customer_name,FDITS.name as food_item_name,ODRITS.quantity as quantity,ODRITS.price as price
FROM food_items as FDITS
INNER JOIN order_items as ODRITS
ON FDITS.food_id=ODRITS.food_id

INNER JOIN orders as ODR
ON ODRITS.order_id=ODR.order_id

INNER JOIN customers as CTR
ON ODR.customer_id=CTR.customer_id;

-- 16. Display all orders that have a payment record, display order_id,customer_name,payment_method,payment_status,amount
SELECT * FROM customers;
SELECT * FROM orders;
SELECT * FROM payments;

SELECT ODR.order_id as order_id,CTR.name as customer_name,PTS.payment_method as payment_method,PTS.payment_status as payment_status,PTS.amount as amount
FROM customers as CTR
INNER JOIN orders as ODR
ON CTR.customer_id=ODR.customer_id

INNER JOIN payments as PTS
ON ODR.order_id=PTS.order_id;

-- **** Subqueries in SQL

-- 1. Find all food items whose price is greater than the average price of all food items, display food_id,name,price
SELECT * FROM food_items;

SELECT AVG(price) as average_price FROM food_items;
SELECT * FROM food_items WHERE price > 140;

SELECT food_id,name,price FROM food_items WHERE price > 
(SELECT AVG(price) FROM food_items);

-- 2. Find all customers who have placed atleast one order, display customer_id,name,email
SELECT * FROM customers;
SELECT * FROM orders;

SELECT * FROM customers WHERE customer_id IN (1,2,3,4,5);

SELECT customer_id,name,email FROM customers WHERE customer_id IN (SELECT customer_id FROM orders);

-- 3. Find the orders having the highest total amount, display order_id,customer_id,total_amount
SELECT * FROM orders;

SELECT MAX(total_amount) as maximum_amount FROM orders;
SELECT * FROM orders WHERE total_amount = 1340;

SELECT order_id,customer_id,total_amount FROM orders WHERE total_amount = (SELECT MAX(total_amount) FROM orders);

-- 4. Find restaurants whose average order amount is greater than the average order amount across all orders, display restaurant_id,restaurant_name,average_order_amount
SELECT * FROM restaurants;
SELECT * FROM orders;

SELECT restaurant_id,COUNT(order_id) as total_orders,AVG(total_amount) as average_order_amount 
FROM orders GROUP BY restaurant_id 
HAVING average_order_amount > (SELECT AVG(total_amount) FROM orders);

SELECT RTS.restaurant_id as restaurant_id,RTS.name as restaurant_name,COUNT(order_id) as total_orders,AVG(total_amount) as average_order_amount 
FROM orders as ODR
INNER JOIN restaurants as RTS
ON ODR.restaurant_id=RTS.restaurant_id
GROUP BY RTS.restaurant_id,RTS.name
HAVING average_order_amount > (SELECT AVG(total_amount) FROM orders);

-- 5. Find customers whose total order amount is greater than the average total spending per customer, display customer_id,total_order_amount
SELECT * FROM customers;
SELECT * FROM orders;

SELECT customer_id,COUNT(order_id) as total_orders,SUM(total_amount) as total_order_amount 
FROM orders GROUP BY customer_id
HAVING total_order_amount > 800;

SELECT customer_id,COUNT(order_id) as total_orders,SUM(total_amount) as total_order_amount 
FROM orders GROUP BY customer_id
HAVING total_order_amount > 
(SELECT AVG(total_order_amount) FROM (SELECT customer_id,COUNT(order_id) as total_orders,SUM(total_amount) as total_order_amount 
FROM orders GROUP BY customer_id) as temp);

-- 6. Find all customers who have never placed an order, display customer_id,name,email
SELECT * FROM customers;
SELECT * FROM orders;

SELECT * FROM customers WHERE customer_id NOT IN (1,2,3,4,5);

SELECT customer_id,name,email FROM customers WHERE customer_id NOT IN (SELECT customer_id FROM orders);

-- ***** CASE expressions

-- It is similar to if-else if-else in C++.
-- It usually creates a calculated value/column.
-- When conditions overlap, we generally put the more restrictive/higher condition first.
-- syntax :-
-- CASE
--    WHEN condition1 THEN statement1
--    WHEN condition2 THEN statement2
--    WHEN condition3 THEN statement3
--    -------------------------
--    ELSE statementn
-- END as alias/column_name

-- 1. Display order_id,total_amount and a new order_category column using the rules :-
-- total_amount >= 500 → High
-- total_amount >= 300 → Medium
-- otherwise → Low

SELECT * FROM orders;

SELECT order_id,total_amount,
  CASE
      WHEN total_amount >= 500 THEN "High"
      WHEN total_amount >= 300 THEN "Medium"
      ELSE "Low"
  END as order_category
FROM orders;

-- So order_category becomes a new calculated column in the query result. It doesn't actually add a column to the orders table.

-- 2. Display order_id,status and a new column called order_progress
SELECT * FROM orders;

SELECT order_id,status,
	CASE
         WHEN status = 'Pending' THEN 'Not started'
         WHEN status = 'Confirmed' THEN 'Processing'         
         WHEN status = 'Preparing' THEN 'Processing'
         WHEN status = 'Out for delivery' THEN 'On the way'
         WHEN status = 'Delivered' THEN 'Completed'
         WHEN status = 'Cancelled' THEN 'Cancelled'
	END as order_progress
FROM orders;

-- We don't necessarily need an ELSE here because we've covered all six valid order statuses defined by our table's CHECK constraint.
-- If some unexpected status existed, however, the CASE expression without ELSE would return NULL.

-- 3. Display order_id,total_amount and a new order_category column using the rules :-
-- total_amount >= 500 → High
-- total_amount >= 300 → Medium
-- otherwise → Low
-- Then sort the results by total_amount from highest to lowest.
SELECT * FROM orders;

SELECT order_id,total_amount,
     CASE
          WHEN total_amount >= 500 THEN 'High'
          WHEN total_amount >= 300 THEN 'Medium'
          ELSE 'Low'
     END as order_category
FROM orders ORDER BY total_amount DESC;

-- ****** Real-world business queries

-- 1. For each restaurant, display restaurant_id,restaurant_name,total_orders,total_revenue, but only include restaurants whose total revenue is greater than rupees 400
SELECT * FROM restaurants;
SELECT * FROM orders;

SELECT RTS.restaurant_id as restaurant_id,RTS.name as restaurant_name,COUNT(ODR.order_id) as total_orders,SUM(ODR.total_amount) as total_revenue
FROM orders as ODR
INNER JOIN restaurants as RTS
ON ODR.restaurant_id=RTS.restaurant_id 
GROUP BY RTS.restaurant_id,RTS.name
HAVING total_revenue > 400;

-- The key difference from your earlier query is that now we're treating it as a business/reporting query.

-- 2. Display customers who have spent more than rupees 400 in total orders, display customer_id,customer_name,total_orders,total_order_amount
SELECT * FROM customers;
SELECT * FROM orders;

SELECT CTR.customer_id as customer_id,CTR.name as customer_name,COUNT(ODR.order_id) as total_orders,SUM(ODR.total_amount) as total_order_amount
FROM orders as ODR
INNER JOIN customers as CTR
ON ODR.customer_id=CTR.customer_id
GROUP BY CTR.customer_id,CTR.name
HAVING total_order_amount > 400;

-- 3. Display order_id,status,total_amount and a new order_priority column using the rules :-
-- total_amount >= 500 → High
-- total_amount >= 300 → Medium
-- otherwise → Low
-- Then sort the results by priority, with High first, followed by Medium, then Low.
SELECT * FROM orders;

SELECT order_id,status,total_amount,
     CASE
          WHEN total_amount >= 500 THEN 'High'
          WHEN total_amount >= 300 THEN 'Medium'
          ELSE 'Low'
	 END as order_priority
FROM orders;

SELECT order_id,status,total_amount,
     CASE
          WHEN total_amount >= 500 THEN 'High'
          WHEN total_amount >= 300 THEN 'Medium'
          ELSE 'Low'
	 END as order_priority
FROM orders
ORDER BY order_priority ASC;

-- CASE expression can be used inside ORDER BY to create a custom business-defined sorting order.
SELECT order_id,status,total_amount,
     CASE
          WHEN total_amount >= 500 THEN 'High'
          WHEN total_amount >= 300 THEN 'Medium'
          ELSE 'Low'
	 END as order_priority
FROM orders
ORDER BY
     CASE
          WHEN total_amount >= 500 THEN 1
          WHEN total_amount >= 300 THEN 2
          ELSE 3
	 END
ASC;

-- Note : We have two different CASE expressions use case :-

-- 1. Here order_category becomes a new calculated column in the query result. It doesn't actually add a column to the orders table.
-- CASE
--    WHEN total_amount >= 500 THEN 'High'
--    WHEN total_amount >= 300 THEN 'Medium'
--    ELSE 'Low'
-- END AS order_priority

-- 2. CASE expression can also be used inside ORDER BY to create a custom business-defined sorting order.
-- CASE
--    WHEN total_amount >= 500 THEN 1
--    WHEN total_amount >= 300 THEN 2
--    ELSE 3
-- END




