-- parent table of addresses table
CREATE TABLE customers(
  customer_id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(20) NOT NULL,
  phone VARCHAR(20) UNIQUE NOT NULL,
  email VARCHAR(50) UNIQUE NOT NULL,
  password VARCHAR(20) NOT NULL,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE customers;
TRUNCATE TABLE customers;

-- parent table of food_items
CREATE TABLE restaurants(
  restaurant_id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(50) NOT NULL,
  address VARCHAR(100) NOT NULL,
  phone VARCHAR(20) UNIQUE NOT NULL,
  city VARCHAR(20) NOT NULL,
  rating DECIMAL(2,1) DEFAULT 0.0 CHECK (rating BETWEEN 0.0 AND 5.0)
);

DROP TABLE restaurants;
TRUNCATE TABLE restaurants;

CREATE TABLE delivery_partners(
  partner_id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(20) NOT NULL,
  phone VARCHAR(20) UNIQUE NOT NULL,
  vehicle_type VARCHAR(20) NOT NULL,
  availability_status VARCHAR(20) NOT NULL DEFAULT "Available" CHECK (availability_status IN ("Available","Not Available"))
);

DROP TABLE delivery_partners;
TRUNCATE TABLE delivery_partners;

-- child table of customers table
CREATE TABLE addresses(
   address_id INT PRIMARY KEY AUTO_INCREMENT,
   address_line VARCHAR(100) NOT NULL,
   customer_id INT NOT NULL,
   city VARCHAR(20) NOT NULL,
   state VARCHAR(20) NOT NULL,
   pincode VARCHAR(20) NOT NULL,
   
   FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
   ON UPDATE CASCADE
   ON DELETE CASCADE
);

DROP TABLE addresses;
TRUNCATE TABLE addresses;

-- child table of restaurants table
CREATE TABLE food_items(
  food_id INT PRIMARY KEY AUTO_INCREMENT,
  restaurant_id INT NOT NULL,
  name VARCHAR(20) UNIQUE NOT NULL,
  description VARCHAR(100),
  price DECIMAL(10,2) NOT NULL, -- current price of the food
  category VARCHAR(50) NOT NULL, -- pizza, burger, beverage, etc.
  availability_status TINYINT(1) NOT NULL DEFAULT 1 CHECK (availability_status IN (0,1)),
  
  FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id)
  ON UPDATE CASCADE
  ON DELETE CASCADE
);

DROP TABLE food_items;
TRUNCATE TABLE food_items;

-- child table of customers, restaurants, addresses table
CREATE TABLE orders(
  order_id INT PRIMARY KEY AUTO_INCREMENT,
  customer_id INT NOT NULL,
  restaurant_id INT NOT NULL,
  address_id INT NOT NULL,
  order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
  status VARCHAR(20) NOT NULL DEFAULT "Pending" CHECK (status IN ("Pending","Confirmed","Preparing","Out for delivery","Delivered","Cancelled")),
  total_amount DECIMAL(10,2) NOT NULL, -- total amount of the order
  
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
  ON UPDATE CASCADE
  ON DELETE CASCADE,
  FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id)
  ON UPDATE CASCADE
  ON DELETE CASCADE,
  FOREIGN KEY (address_id) REFERENCES addresses(address_id)
  ON UPDATE CASCADE
  ON DELETE CASCADE
);

DROP TABLE orders;
TRUNCATE TABLE orders;

-- child table of orders, food_items table
CREATE TABLE order_items(
  order_item_id INT PRIMARY KEY AUTO_INCREMENT,
  order_id INT NOT NULL,
  food_id INT NOT NULL,
  quantity INT NOT NULL,
  price DECIMAL(10,2) NOT NULL, -- price of the food at the time of order
  
  FOREIGN KEY (order_id) REFERENCES orders(order_id)
  ON UPDATE CASCADE
  ON DELETE CASCADE,
  FOREIGN KEY (food_id) REFERENCES food_items(food_id)
  ON UPDATE CASCADE
  ON DELETE CASCADE
);

DROP TABLE order_items;
TRUNCATE TABLE order_items;

-- child table of orders table
CREATE TABLE payments(
  payment_id INT PRIMARY KEY AUTO_INCREMENT,
  order_id INT NOT NULL UNIQUE,
  payment_status VARCHAR(20) NOT NULL DEFAULT "Pending" CHECK (payment_status IN ("Pending","Successful","Failed","Refunded")),
  payment_method VARCHAR(20) NOT NULL DEFAULT "UPI" CHECK (payment_method IN ("UPI","Credit Card","Debit Card","Net Banking","Cash on delivery")),
  payment_date DATETIME DEFAULT CURRENT_TIMESTAMP,
  amount DECIMAL(10,2) NOT NULL, -- total amount to be paid
  
  FOREIGN KEY (order_id) REFERENCES orders(order_id)
  ON UPDATE CASCADE
  ON DELETE CASCADE
);

DROP TABLE payments;
TRUNCATE TABLE payments;

-- child table of delivery_partners, orders table
CREATE TABLE deliveries(
  delivery_id INT PRIMARY KEY AUTO_INCREMENT,
  partner_id INT NOT NULL,
  order_id INT NOT NULL UNIQUE,
  delivery_status VARCHAR(20) NOT NULL DEFAULT "Assigned" CHECK (delivery_status IN ("Assigned","Picked Up","Out for delivery","Delivered")),
  assigned_at DATETIME,
  picked_up_at DATETIME,
  delivered_at DATETIME,
  
  FOREIGN KEY (partner_id) REFERENCES delivery_partners(partner_id)
  ON UPDATE CASCADE
  ON DELETE CASCADE,
  FOREIGN KEY (order_id) REFERENCES orders(order_id)
  ON UPDATE CASCADE
  ON DELETE CASCADE
);

DROP TABLE deliveries;
TRUNCATE TABLE deliveries;

-- child table of customers, restaurants, orders table
CREATE TABLE reviews(
  review_id INT PRIMARY KEY AUTO_INCREMENT,
  comment VARCHAR(100) NOT NULL,
  rating DECIMAL(2,1) NOT NULL DEFAULT 0.0 CHECK (rating BETWEEN 0.0 AND 5.0),
  review_date DATETIME DEFAULT CURRENT_TIMESTAMP,
  customer_id INT NOT NULL,
  restaurant_id INT NOT NULL,
  order_id INT NOT NULL UNIQUE,
  
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
  ON UPDATE CASCADE
  ON DELETE CASCADE,
  FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id)
  ON UPDATE CASCADE
  ON DELETE CASCADE,
  FOREIGN KEY (order_id) REFERENCES orders(order_id)
  ON UPDATE CASCADE
  ON DELETE CASCADE
);

DROP TABLE reviews;
TRUNCATE TABLE reviews;



