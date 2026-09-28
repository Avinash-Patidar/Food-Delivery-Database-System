-- 1. data insertion inside customers table
INSERT INTO customers
(name,phone,email,password)
VALUES
("Avinash Patidar","+91-6264244467","avinashp.mca24@nitp.ac.in","Avi01@44"),
("Kritika Patidar","+91-6264244468","kritikap.mca24@nitp.ac.in","Kriti01@44"),
("Nitika Patidar","+91-6264244469","nitikap.mca24@nitp.ac.in","Niti01@44"),
("Ritika Patidar","+91-6264244470","ritikap.mca24@nitp.ac.in","Riti01@44"),
("Pritika Patidar","+91-6264244471","pritikap.mca24@nitp.ac.in","Priti01@44");

SELECT * FROM customers;

SELECT COUNT(customer_id) as total_customers FROM customers;

-- 2. data insertion inside restaurants table
INSERT INTO restaurants
(name,address,phone,city,rating)
VALUES
("Meghdoot Garden","MG Road","+91-9123456780","Ujjain",4.5),
("Food Paradise","Madhu-milon Square","+91-9123456781","Agar",4.2),
("The Food Hub","Ujjain-Agar Road","+91-9123456782","Nalkheda",4.6),
("Star Garden","Near Sweaty Bagh","+91-9123456783","Ujjain",4.7),
("Mid Way","Shivaji Square","+91-9123456784","Agar",4.0);

SELECT * FROM restaurants;

SELECT COUNT(restaurant_id) as total_restaurants FROM restaurants;

-- 3. data insertion inside delivery_partners
INSERT INTO delivery_partners
(name,phone,vehicle_type,availability_status)
VALUES
("Deepak Singh","+91-9123456794","Scooter","Not Available"),
("Ravi Verma","+91-9123456795","Bike","Available"),
("Vikas Sharma","+91-9123456796","Scooter","Not Available"),
("Manish Yadav","+91-9123456797","Bike","Available"),
("Pawan Kumar","+91-9123456798","Scooter","Not Available");

SELECT * FROM delivery_partners;

SELECT COUNT(partner_id) as total_partners FROM delivery_partners;

-- 4. data insertion inside addresses table
INSERT INTO addresses
(address_line,customer_id,city,state,pincode)
VALUES
("45 MG Road",1,"Ujjain","Madhya Pradesh","452001"),
("47 Agar-Ujjain Road",2,"Agar","Madhya Pradesh","472010"),
("46 Shivaji Bypass",3,"Nalkheda","Madhya Pradesh","465445"),
("45 Ring Road",4,"Ujjain","Madhya Pradesh","453005"),
("45 Madhu-milon Square",5,"Ujjain","Madhya Pradesh","454001"),
("46 Ram-setu Park",1,"Nalkheda","Madhya Pradesh","462001"),
("47 Mid Night Square",1,"Agar","Madhya Pradesh","472101"),
("45 Ujjain-Kota Road",2,"Ujjain","Madhya Pradesh","452501"),
("46 Slow-Fast Bypass",4,"Nalkheda","Madhya Pradesh","462011"),
("47 Star Square",4,"Agar","Madhya Pradesh","472021");

SELECT * FROM addresses;

SELECT customer_id,COUNT(address_id) as total_addresses FROM addresses GROUP BY customer_id;

-- 5. data insertion inside food_items table
INSERT INTO food_items
(restaurant_id,name,description,price,category,availability_status)
VALUES
(1,"Paneer Butter Masala","Creamy paneer cooked in buttery tomato gravy",220.00,"Main Course",1),
(1,"Dal Tadka","Yellow lentils tempered with Indian spices",140.00,"Starter",1),
(1,"Masala Dosa","Crispy dosa served with potato masala",120.00,"South Indian",1),

(2,"Idli Sambar","Soft idlis served with sambar",90.00,"South Indian",1),
(2,"Paneer Dosa","Dosa filled with spiced paneer",160.00,"South Indian",1),
(2,"Veg Burger","Burger with fresh vegetables and cheese",150.00,"Fast Food",1),

(3,"French Fries","Crispy golden potato fries",100.00,"Fast Food",1),
(3,"Veg Pizza","Pizza topped with fresh vegetables and cheese",250.00,"Pizza",0),
(3,"Garlic Bread","Toasted bread with garlic and herbs",120.00,"Side Dish",1),

(4,"Pasta Alfredo","Creamy white sauce pasta",200.00,"Pasta",1),
(4,"Veg Biryani","Aromatic basmati rice with mixed vegetables",180.00,"Rice",1),
(4,"Aloo Paratha","A flatbread stuffed with spiced mashed potatoes and cooked on a griddle",80.00,"Breakfast / Main Course",1),

(5,"Paneer Tikka","Marinated pieces of paneer grilled with onions and peppers",100.00,"Starter / Appetizer",1),
(5,"Dal Makhani","A rich,creamy lentil dish made mainly with black lentils and kidney beans,cooked slowly",120.00,"Main Course",1),
(5,"Pav Bhaji","Spiced mashed vegetable curry served with buttered and toasted bread rolls called pav",90.00,"Street Food / Main Course",1);

SELECT * FROM food_items;

SELECT restaurant_id,COUNT(food_id) as total_food_items FROM food_items GROUP BY restaurant_id;

-- 6. data insertion inside orders table
INSERT INTO orders
(customer_id,restaurant_id,address_id,status,total_amount)
VALUES
(1,1,1,"Delivered",440.00),
(1,2,1,"Delivered",210.00),
(2,5,10,"Preparing",530.00),
(2,2,5,"Confirmed",250.00),
(3,5,9,"Out for delivery",420.00),
(4,3,1,"Cancelled",280.00),
(4,4,1,"Delivered",220.00),
(5,5,2,"Delivered",250.00),
(5,5,2,"Pending",300.00),
(5,5,2,"Delivered",500.00);

SELECT * FROM orders;

SELECT customer_id,COUNT(order_id) as total_orders FROM orders GROUP BY customer_id;
SELECT restaurant_id,COUNT(order_id) as total_orders FROM orders GROUP BY restaurant_id;
SELECT address_id,COUNT(order_id) as total_orders FROM orders GROUP BY address_id;

SELECT status,COUNT(order_id) as total_orders FROM orders GROUP BY status;

SELECT * FROM orders WHERE status="Delivered";

SELECT * FROM orders WHERE status="Cancelled";

SELECT customer_id FROM orders WHERE status="Delivered";

SELECT SUM(total_amount) as total_revenue FROM orders WHERE status="Delivered";

-- 7. data insertion inside order_items table
INSERT INTO order_items
(order_id,food_id,quantity,price)
VALUES
(1,1,1,220.00),
(1,3,2,400.00),

(2,7,1,100.00),
(2,8,3,550.00),

(3,2,1,80.00),
(3,4,1,90.00),

(4,5,1,150.00),
(4,6,1,200.00),

(5,11,2,440.00),
(5,12,3,900.00),

(6,9,1,70.00),
(6,10,1,110.00),

(7,1,3,250.00),
(7,2,1,120.00),

(8,1,1,70.00),
(8,2,2,210.00),

(9,14,1,100.00),
(9,15,1,200.00),

(10,11,2,300.00),
(10,12,1,200.00);

SELECT * FROM order_items;

SELECT order_id,COUNT(order_item_id) as total_items FROM order_items GROUP BY order_id;

SELECT food_id,COUNT(order_item_id) as total_sales FROM order_items GROUP BY food_id;

SELECT order_id,SUM(price) as total_price FROM order_items GROUP BY order_id;

-- dynamically update the orders table total_amount column
UPDATE orders

JOIN (SELECT order_id,SUM(price) as total_price FROM order_items GROUP BY order_id) as temp
ON orders.order_id=temp.order_id

SET orders.total_amount=temp.total_price;

-- 8. data insertion inside payments table
INSERT INTO payments
(order_id,payment_status,payment_method,amount)
VALUES
(1,"Successful","UPI",300.00),
(2,"Successful","Net Banking",210.00),
(3,"Successful","Credit Card",530.00),
(4,"Pending","UPI",250.00),
(5,"Successful","Cash on delivery",420.00),
(6,"Successful","UPI",390.00),
(7,"Refunded","Debit Card",400.00),
(8,"Successful","UPI",350.00),
(9,"Successful","Net Banking",550.00),
(10,"Failed","Cash on delivery",900.00);

SELECT * FROM payments;

SELECT payment_status,COUNT(payment_id) as total_payments FROM payments GROUP BY payment_status;

-- dynamically update the payments table amount column
UPDATE payments

JOIN orders
ON payments.order_id=orders.order_id

SET payments.amount=orders.total_amount;

-- 9. data insertion inside deliveries table
INSERT INTO deliveries
(partner_id,order_id,delivery_status,assigned_at,picked_up_at,delivered_at)
VALUES
(1,1,"Delivered",'2026-08-31 10:00:00','2026-09-01 10:30:00','2026-09-05 11:00:00'),
(2,2,"Delivered",'2026-08-16 10:30:00','2026-08-17 10:40:00','2026-08-20 11:30:00'),
(3,3,"Out for delivery",'2026-07-30 11:00:00','2026-08-01 10:30:00',NULL),
(4,4,"Assigned",'2026-07-25 09:30:30',NULL,NULL),
(5,5,"Out for delivery",'2026-08-20 08:00:00','2026-08-21 10:30:00',NULL),
(3,6,"Delivered",'2026-08-21 10:40:50','2026-08-23 10:45:50','2026-08-25 11:30:30'),
(3,7,"Picked Up",'2026-08-25 04:00:00','2026-08-27 09:30:00',NULL),
(1,8,"Delivered",'2026-08-28 10:50:00','2026-08-30 11:30:45','2026-09-05 01:00:00'),
(1,9,"Picked Up",'2026-08-11 10:00:30','2026-08-13 10:20:00',NULL),
(2,10,"Delivered",'2026-08-01 10:20:30','2026-08-05 12:30:05','2026-08-16 12:40:50');

SELECT * FROM deliveries;

SELECT delivery_status,COUNT(delivery_id) as total_deliveries FROM deliveries GROUP BY delivery_status;

-- 10. data insertion inside reviews table
INSERT INTO reviews
(comment,rating,customer_id,restaurant_id,order_id)
VALUES
("Excellent food and fast delivery.",4.5,1,1,1),
("Good taste and reasonable price.",4.2,1,1,2),
("Very tasty food and good quality.",4.3,2,1,6),
("Good pizza and pasta. Delivery was quick.",4.7,3,5,8),
("Food was good but delivery was slightly late.",4.0,4,4,10);

SELECT * FROM reviews;

SELECT rating,COUNT(review_id) as total_reviews FROM reviews GROUP BY rating ORDER BY rating ASC;










