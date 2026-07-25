-- Index 1 - Customer Email
CREATE INDEX idx_customer_email
ON Customer(Email);

-- Customer Phone
CREATE INDEX idx_customer_phone
ON Customer(Phone_Number);

-- Orders Customer
CREATE INDEX idx_orders_customer
ON Orders(Customer_ID);

--  Orders Restaurant
CREATE INDEX idx_orders_restaurant
ON Orders(Restaurant_ID);

-- Orders Status
CREATE INDEX idx_orders_status
ON Orders(Status);

-- Payment Status
CREATE INDEX idx_payment_status
ON Payment(Payment_Status);

-- Payment Order
CREATE INDEX idx_payment_order
ON Payment(Order_ID);

-- Menu Item Restaurant
CREATE INDEX idx_menu_restaurant
ON Menu_Item(Restaurant_ID);

-- Review Restaurant
CREATE INDEX idx_review_restaurant
ON Review(Restaurant_ID);

-- Delivery Assignment
CREATE INDEX idx_delivery_assignment
ON Delivery_Assignment(Delivery_ID);

-- Inventory
CREATE INDEX idx_inventory_restaurant
ON Inventory(Restaurant_ID);

-- Coupon Code
CREATE INDEX idx_coupon_code
ON Coupon(Coupon_Code);