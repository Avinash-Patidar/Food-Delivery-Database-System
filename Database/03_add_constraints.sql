-- 1. add constraints inside customers table

-- 2. add constraints inside restaurants table
     -- already apply a CHECK constraint for valid rating

-- 3. add constraints inside delivery_partners table
     -- already apply a CHECK constraint for valid availability_status

-- 4. add constraints inside addresses table

-- 5. add constraints inside food_items table
     -- already apply a CHECK constraint for valid availability_status

ALTER TABLE food_items
ADD CONSTRAINT check_price CHECK (price >= 0);

-- 6. add constraints inside orders table
     -- already apply a CHECK constraint for valid status

ALTER TABLE orders
ADD CONSTRAINT check_total_amount CHECK (total_amount >= 0);

-- 7. add constraints inside order_items table
ALTER TABLE order_items
ADD CONSTRAINT check_quantity CHECK (quantity > 0); -- an order item should have atleast 1 quantity

ALTER TABLE order_items
ADD CONSTRAINT check_price CHECK (price >= 0);

-- 8. add constraints inside payments table
     -- already apply a CHECK constraint for valid payment_status
     -- already apply a CHECK constraint for valid payment_method

ALTER TABLE payments
ADD CONSTRAINT check_amount CHECK (amount >= 0);

-- 9. add constraints inside deliveries table
     -- already apply a CHECK constraint for valid delivery_status

-- 10. add constraints inside reviews table
     -- already apply a CHECK constraint for valid rating



