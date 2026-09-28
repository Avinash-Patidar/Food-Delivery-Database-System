-- Project Name : Online Food Delivery Database System

-- *** Database Design ***

-- * Requirements
-- ** Database entities/tables design
-- *** Entities/Tables & Relationships
-- **** Normalization or Database Normalization
-- ***** ER/EER diagram
-- ****** Design Decisions

=========================================================
-- * Requirements
=========================================================
We will design a simplified real-world Food Delivery Database System to manage customers, restaurants, food items, orders, payments, deliveries, and reviews.

Customers can :
-- 1. Register and maintain their account information.
-- 2. Maintain multiple delivery addresses.
-- 3. Browse restaurants and their food items.
-- 4. Place orders from restaurants.
-- 5. Make payments for their orders.
-- 6. Track the status of their orders and deliveries.
-- 7. Give ratings and reviews for completed orders.

Restaurants can :
-- 1. Manage their food items.
-- 2. Maintain food prices and availability.
-- 3. Receive customer orders.
-- 4. Process customer orders.

Delivery partners can :
-- 1. Be assigned to deliveries.
-- 2. Pick up customer orders.
-- 3. Deliver orders to customers.
-- 4. Maintain their delivery status.

The system should maintain :
-- 1. Customer and address information.
-- 2. Restaurant and food item information.
-- 3. Order and order-item details.
-- 4. Payment information.
-- 5. Delivery and delivery-partner information.
-- 6. Customer reviews and ratings.

==========================================================================
-- ** Database entities/tables design (identify the main entities/tables)
==========================================================================
We can identify our main entities/tables :

1. customers : Stores customer information.
2. delivery_partners : Stores delivery partner information.
3. restaurants : Stores restaurant information.
4. addresses : A customer can have multiple addresses.
5. food_items : Food items belong to restaurants.
6. orders : Represents a customer's order. '
7. order_items : Stores individual items within an order.
8. payments : Stores payment details for each order.
9. deliveries : Stores delivery information.
10. reviews : Stores review information associated with an order.

So initially we have 10 entities/tables in our database.

Note : Suppose a customer places a order that contains :
2 × Poha
1 × Samosa
3 × Jalebi
One order contains multiple food items.
orders 1 ---------- N food_items
And,
The same food item can appear in many different orders.
food_items 1 ---------- N orders
Therefore :
orders  ←→  food_items is a many-to-many relationship.

We resolve it using an intermediate entity/table named order_items :
orders
  | 1
  | 
  |
  | N
order_items
  | N
  | 
  |
  | 1
food_items

==========================================================================
-- *** Entities/Tables & Relationships (Attributes, Keys & Relationships)
==========================================================================

1. customers

| Column        | Description        | Key    |
| ------------- | ------------------ | ------ |
| `customer_id` | Unique customer ID |   PK   |
| `name`        | Customer name      |        |
| `email`       | Customer email     |        |
| `phone`       | Phone number       |        |
| `password`    | Account password   |        |
| `created_at`  | Registration time  |        |

Primary Key : customer_id

===========================================================================
2. delivery_partners

| Column                | Description            | Key    |
| --------------------- | ---------------------- | ------ |
| `partner_id`          | Unique partner ID      |   PK   |
| `name`                | Partner name           |        |
| `phone`               | Phone number           |        |
| `vehicle_type`        | Scooter/Bike/etc.      |        |
| `availability_status` | Available/Not Available|        |

Primary Key : partner_id

===========================================================================
3. restaurants

| Column          | Description          | Key    |
| --------------- | -------------------- | ------ |
| `restaurant_id` | Unique restaurant ID |   PK   |
| `name`          | Restaurant name      |        |
| `address`       | Restaurant address   |        |
| `city`          | City                 |        |
| `phone`         | Contact number       |        |
| `rating`        | Average rating       |        |

Primary Key : restaurant_id

===========================================================================
4. addresses
A customer can have multiple addresses.

| Column         | Description       | Key    |
| -------------- | ----------------- | ------ |
| `address_id`   | Unique address ID |   PK   |
| `customer_id`  | Owner of address  |   FK   |
| `address_line` | Street/locality   |        |
| `city`         | City              |        |
| `state`        | State             |        |
| `pincode`      | PIN code          |        |

Primary Key : address_id
Foreign Key : customer_id
Relationship :
customers 1 ───────── N addresses

===========================================================================
5. food_items
A restaurant can have multiple food items.

| Column                 | Description            | Key    |
| ---------------------- | ---------------------- | ------ |
| `food_id`              | Unique food ID         |   PK   |
| `restaurant_id`        | Restaurant selling it  |   FK   |
| `name`                 | Food name              |        |
| `description`          | Food description       |        |
| `price`                | Current price          |        |
| `category`             | Food category          |        |
| `availability_status`  | Available/Not Available|        |

Primary Key : food_id
Foreign Key : restaurant_id
Relationship :
restaurants 1 ───────── N food_items

===========================================================================
6. orders
A customer can place multiple orders.
A restaurant can receive multiple orders.
Multiple orders can be delivered at the same address.

| Column          | Description                | Key    |
| --------------- | -------------------------- | ------ |
| `order_id`      | Unique order ID            |   PK   |
| `customer_id`   | Customer who ordered       |   FK   |
| `restaurant_id` | Restaurant receiving order |   FK   |
| `address_id`    | Delivery address           |   FK   |
| `order_date`    | Date/time of order         |        |
| `status`        | Order status               |        |
| `total_amount`  | Total order amount         |        |

Primary Key : order_id
Foreign Key : customer_id
Foreign Key : restaurant_id
Foreign Key : address_id
Relationships :
customers   1 ───────── N orders
restaurant  1 ───────── N orders
addresses   1 ───────── N orders

===========================================================================
7. order_items

Suppose a customer places a order that contains :
2 × Poha
1 × Samosa
3 × Jalebi
One order contains multiple food items.
orders 1 ---------- N food_items
And,
The same food item can appear in many different orders.
food_items 1 ---------- N orders
Therefore :
orders  ←→  food_items is a many-to-many relationship.
or
orders N ───────── N food_items

We resolve it using an intermediate entity/table named order_items :
orders
  | 1
  | 
  |
  | N
order_items
  | N
  | 
  |
  | 1
food_items

This is our junction table between orders and food_items.

| Column          | Description              | Key    |
| --------------- | ------------------------ | ------ |
| `order_item_id` | Unique order-item record |   PK   |
| `order_id`      | Related order            |   FK   |
| `food_id`       | Ordered food             |   FK   |
| `quantity`      | Quantity ordered         |        |
| `price`         | Price at time of order   |        |

Primary Key : order_item_id
Foreign Key : order_id
Foreign Key : food_id
Relationships :
orders     1 ───────── N order_items
food_items 1 ───────── N order_items

===========================================================================
8. payments
A order has only one payment.

| Column           | Description            | Key    |
| ---------------- | ---------------------- | ------ |
| `payment_id`     | Unique payment ID      |   PK   |
| `order_id`       | Related order          |   FK   |
| `payment_method` | UPI/Net Banking,etc.   |        |
| `payment_status` | Successful/Pending,etc.|        |
| `payment_date`   | Payment time           |        |
| `amount`         | Paid amount            |        |

Primary Key : payment_id
Foreign Key : order_id
Relationship :
orders 1 ───────── 1 payments

===========================================================================
9. deliveries
Only one delivery is associated with one order.
A partner can handle multiple deliveries.

| Column                | Description              | Key    |
| --------------------- | ------------------------ | ------ |
| `delivery_id`         | Unique delivery ID       |   PK   |
| `order_id`            | Related order            |   FK   |
| `partner_id`          | Assigned partner         |   FK   |
| `assigned_at`         | Assignment time          |        |
| `picked_up_at`        | Pickup time              |        |
| `delivered_at`        | Delivery completion time |        |
| `delivery_status`     | Delivery status          |        |

Primary Key : delivery_id
Foreign Key : order_id
Foreign Key : partner_id
Relationships :
orders            1 ───────── 1 deliveries
delivery_partners 1 ───────── N deliveries

===========================================================================
10. reviews
A customer can write multiple reviews.
A restaurant can get multiple reviews.
Only one review is associated with one order.

| Column          | Description         | Key    |
| --------------- | ------------------- | ------ |
| `review_id`     | Unique review ID    |   PK   |
| `customer_id`   | Reviewer            |   FK   |
| `restaurant_id` | Reviewed restaurant |   FK   |
| `order_id`      | Related order       |   FK   |
| `rating`        | Average rating      |        |
| `comment`       | Review text         |        |
| `review_date`   | Review time         |        |

Primary Key : review_id
Foreign Key : customer_id
Foreign Key : restaurant_id
Foreign Key : order_id
Relationships :
customers   1 ───────── N reviews
restaurants 1 ───────── N reviews
orders      1 ───────── 1 reviews

===========================================================================
Final relationship map :

customers                                                                    restaurants
   │                                                                              |
   |----------< addresses -----|                                                  |
   │       |-------------------|                                                  |
   |       |                                                                      |
   |       |      |-----< order_items >---------- food_items >--------------------|
   |       |      |                                                               |            
   │       |      |                                                               |            
   │       |      |                                                               |            
   |-------|--< orders >----------------------------------------------------------|                  
   |                                                                              |
   |                                                                              |
   |----------< reviews >---------------------------------------------------------|
   
orders
   │
   |---------- payments
   │
   |---------- deliveries >---------- delivery_partners
   |
   |---------- reviews
   
Here < or > means many.
So, for example :
customers 1 ----------< orders
means one customer can have many orders.

==================================================
-- **** Normalization or Database Normalization
==================================================
Normalization is important because it helps us reduce duplicate data, avoid inconsistencies, and design a clean relational database.
We will take our Food Delivery Database and understand 1NF → 2NF → 3NF.

1. First Normal Form — 1NF

A table is in 1NF when :
  - Each column contains atomic (single) values.
  - There are no repeating groups.
  - Each row can be uniquely identified.

Example that violates 1NF :
Suppose we store an order like this :

| order_id | customer | food_items          | quantities |
| -------- | -------- | ------------------- | ---------- |
| 101      | Rahul    | Pizza, Burger, Coke | 2, 1, 3    |

food_items contains multiple values in one cell, that is not atomic.

Our design :
We separate the individual items :

orders :
| order_id | customer_id |
| -------- | ----------- |
| 101      | 5           |

order_items :
| order_item_id | order_id | food_id | quantity |
| ------------- | -------- | ------- | -------- |
| 1             | 101      | 10      | 2        |
| 2             | 101      | 15      | 1        |
| 3             | 101      | 20      | 3        |

Now every cell contains a single value.
Therefore, our design satisfies 1NF.

2. Second Normal Form — 2NF

A table is in 2NF when :
  - It is already in 1NF and every non-key attribute depends on the whole primary key, not just part of it.
  - This mainly becomes important when a table has a composite primary key.

Consider this :
order_items
-------------------------
order_id
food_id
quantity
food_name
food_price

Suppose the primary key is :
(order_id,food_id)

Now "quantity" depends on :
(order_id,food_id)

But "food_name and food_price" depend only on :
food_id

That is a partial dependency.
So,
order_items :
(order_id, food_id, quantity, food_name, food_price) is a bad design.

Our design :
We separate food information :

food_items
-------------------------
food_id
restaurant_id
name
description
price
category
availability_status

And, order-specific information :

order_items
-------------------------
order_item_id
order_id
food_id
quantity
price

Now the information is properly separated.
So our design satisfies 2NF.

3. Third Normal Form — 3NF

A table is in 3NF when :
  - It is in 2NF and non-key attributes do not depend on other non-key attributes.

In simple terms : 
  - Non-key → Non-key dependency should be avoided.

Example :
Imagine :

restaurants
-------------------------
restaurant_id
restaurant_name
city
city_pincode

Here :
restaurant_id → city
city → city_pincode

So, restaurant_id → city_pincode indirectly.

That is a transitive dependency.
We should avoid storing such dependent information unnecessarily.

Our database and 3NF :
We have separated information according to its natural entity.

For example :
customers
-------------------------
customer_id
name
phone
email

Restaurant information stays in :
restaurants
-------------------------
restaurant_id
name
address
phone
city

Food information stays in :
food_items
-------------------------
food_id
restaurant_id
name
description
price
category
availability_status

Order information stays in :
orders
-------------------------
order_id
customer_id
restaurant_id
address_id
order_date
status
total_amount

Therefore, we avoid unnecessarily repeating customer, restaurant, and food information inside the orders table.

Why normalization is useful :
 
Imagine we had 10,000 orders.

Without normalization, we might repeatedly store :
Customer name
Customer phone
Restaurant name
Restaurant address
Food name
Food price
...

This creates huge amounts of duplicate data.

With normalization :

customers ────┐
              │
restaurants ──┼──> orders
              │
food_items ───┘

We store the actual information once and reference it using IDs.

Benefits :
  - Less data redundancy
  - Better consistency
  - Easier updates
  - Easier maintenance
  - Better data integrity

Our normalization result :
Our database design is intended to satisfy 3NF :

1NF
 ↓
Atomic values
 ↓
2NF
 ↓
No partial dependencies
 ↓
3NF
 ↓
No unnecessary transitive dependencies

Current tables :
1. customers
2. delivery_partners
3. restaurants
4. addresses
5. food_items
6. orders
7. order_items
8. payments
9. deliveries
10. reviews

==============================================================
-- ***** ER/EER diagram
==============================================================
Now we can create the final ER (Entity-Relationship) Diagram that shows :

All 10 entities/tables
Primary keys
Foreign keys
1:N relationships
1:1 relationships
How the entire database connects

reference : the complete EER diagram is available in : "EER_diagram.pdf" or "EER_diagram.png"

=========================================================
-- ****** Design Decisions
=========================================================
1. Primary keys uniquely identify records in each table.
2. Foreign keys maintain relationships between tables.
3. UNIQUE constraints prevent duplicate values where required. 
4. CHECK constraints restrict invalid values.
5. order_items.price stores the food price at the time of ordering, preserving historical order information.
6. orders.total_amount stores the total amount of an order.
7. payments.amount stores the payment amount associated with an order.
8. availability_status is used to indicate whether a food item is currently available.
9. order_id is UNIQUE in payments and deliveries to model the current one-to-one relationship.
10. order_id is UNIQUE in reviews so an order can have at most one review.











