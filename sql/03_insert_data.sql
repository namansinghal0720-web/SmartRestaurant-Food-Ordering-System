INSERT INTO Customer
(First_Name, Last_Name, Email, Phone_Number, Password,
Address_Line1, City, State, Postal_Code, Loyalty_Points)
VALUES

('Amit','Sharma','amit.sharma@gmail.com','9876500001','pass123',
'Connaught Place','Delhi','Delhi','110001',120),

('Priya','Patel','priya.patel@gmail.com','9876500002','pass123',
'Navrangpura','Ahmedabad','Gujarat','380009',250),

('Rahul','Verma','rahul.verma@gmail.com','9876500003','pass123',
'Bandra West','Mumbai','Maharashtra','400050',75),

('Sneha','Reddy','sneha.reddy@gmail.com','9876500004','pass123',
'Banjara Hills','Hyderabad','Telangana','500034',310),

('Arjun','Mehta','arjun.mehta@gmail.com','9876500005','pass123',
'MI Road','Jaipur','Rajasthan','302001',150),

('Neha','Singh','neha.singh@gmail.com','9876500006','pass123',
'MG Road','Pune','Maharashtra','411001',95),

('Karan','Malhotra','karan.m@gmail.com','9876500007','pass123',
'Civil Lines','Delhi','Delhi','110054',40),

('Pooja','Nair','pooja.nair@gmail.com','9876500008','pass123',
'Marine Drive','Kochi','Kerala','682011',500),

('Rohit','Jain','rohit.jain@gmail.com','9876500009','pass123',
'T Nagar','Chennai','Tamil Nadu','600017',220),

('Ananya','Das','ananya.das@gmail.com','9876500010','pass123',
'Park Street','Kolkata','West Bengal','700016',180);

INSERT INTO Restaurant
(Restaurant_Name,Phone_Number,Email,Address,City,
Cuisine_Type,Opening_Time,Closing_Time)

VALUES

('Pizza Hub','8000000001','pizzahub@gmail.com',
'Connaught Place','Delhi',
'Italian','10:00:00','23:00:00'),

('Burger Point','8000000002','burgerpoint@gmail.com',
'Bandra','Mumbai',
'Fast Food','09:00:00','22:30:00'),

('Spice Villa','8000000003','spicevilla@gmail.com',
'MG Road','Pune',
'North Indian','11:00:00','23:30:00'),

('Royal Biryani','8000000004','royalbiryani@gmail.com',
'MI Road','Jaipur',
'Mughlai','10:30:00','23:00:00'),

('South Delight','8000000005','southdelight@gmail.com',
'T Nagar','Chennai',
'South Indian','07:00:00','22:00:00'),

('Chinese Wok','8000000006','wok@gmail.com',
'Park Street','Kolkata',
'Chinese','11:00:00','23:30:00'),

('Hyderabad House','8000000007','hyhouse@gmail.com',
'Banjara Hills','Hyderabad',
'Biryani','11:00:00','23:00:00'),

('Kerala Kitchen','8000000008','kerala@gmail.com',
'Marine Drive','Kochi',
'Kerala','08:00:00','22:30:00');

INSERT INTO Restaurant_Manager
(Restaurant_ID,Manager_Name,Phone_Number,Email)

VALUES

(1,'Rajesh Kumar','9000000101','rajesh@pizzahub.com'),

(2,'Sanjay Mehta','9000000102','sanjay@burgerpoint.com'),

(3,'Deepak Sharma','9000000103','deepak@spicevilla.com'),

(4,'Anil Verma','9000000104','anil@royalbiryani.com'),

(5,'Karthik Iyer','9000000105','karthik@southdelight.com'),

(6,'Ramesh Das','9000000106','ramesh@wok.com'),

(7,'Faizan Khan','9000000107','faizan@hyhouse.com'),

(8,'Joseph Mathew','9000000108','joseph@kerala.com');

INSERT INTO Category
(Category_Name)

VALUES

('Pizza'),

('Burger'),

('North Indian'),

('South Indian'),

('Chinese'),

('Biryani'),

('Dessert'),

('Beverages');

INSERT INTO Menu_Item
(Restaurant_ID, Category_ID, Item_Name, Description, Price, Availability)

VALUES

-- ===========================
-- Pizza Hub
-- ===========================

(1,1,'Margherita Pizza','Classic cheese pizza',249.00,TRUE),
(1,1,'Farmhouse Pizza','Loaded with vegetables',349.00,TRUE),
(1,1,'Veggie Supreme Pizza','Vegetables and mozzarella',399.00,TRUE),
(1,1,'Paneer Tikka Pizza','Paneer tikka topping',429.00,TRUE),
(1,1,'Mexican Green Wave','Spicy Mexican flavors',449.00,TRUE),
(1,7,'Chocolate Lava Cake','Molten chocolate cake',129.00,TRUE),
(1,8,'Coca Cola','300 ml bottle',60.00,TRUE),
(1,8,'Garlic Bread','Cheesy garlic bread',149.00,TRUE),

-- ===========================
-- Burger Point
-- ===========================

(2,2,'Veg Burger','Veg patty burger',129.00,TRUE),
(2,2,'Cheese Burger','Loaded cheese burger',169.00,TRUE),
(2,2,'Paneer Burger','Grilled paneer burger',199.00,TRUE),
(2,2,'Double Cheese Burger','Double cheese delight',249.00,TRUE),
(2,2,'French Fries','Crispy fries',99.00,TRUE),
(2,7,'Chocolate Brownie','Brownie with ice cream',149.00,TRUE),
(2,8,'Cold Coffee','Iced coffee',119.00,TRUE),

-- ===========================
-- Spice Villa
-- ===========================

(3,3,'Paneer Butter Masala','Creamy paneer curry',269.00,TRUE),
(3,3,'Dal Tadka','Yellow dal',189.00,TRUE),
(3,3,'Butter Naan','Fresh butter naan',49.00,TRUE),
(3,3,'Jeera Rice','Cumin rice',169.00,TRUE),
(3,3,'Kadai Paneer','Spicy paneer gravy',289.00,TRUE),
(3,3,'Veg Biryani','Mixed vegetable biryani',259.00,TRUE),
(3,8,'Sweet Lassi','Traditional lassi',89.00,TRUE),

-- ===========================
-- Royal Biryani
-- ===========================

(4,6,'Chicken Biryani','Hyderabadi chicken biryani',349.00,TRUE),
(4,6,'Mutton Biryani','Traditional mutton biryani',449.00,TRUE),
(4,6,'Veg Biryani','Vegetable biryani',269.00,TRUE),
(4,6,'Egg Biryani','Egg dum biryani',299.00,TRUE),
(4,7,'Gulab Jamun','Two pieces',79.00,TRUE),
(4,8,'Mineral Water','1 litre bottle',30.00,TRUE),

-- ===========================
-- South Delight
-- ===========================

(5,4,'Masala Dosa','Crispy dosa',139.00,TRUE),
(5,4,'Plain Dosa','Classic dosa',99.00,TRUE),
(5,4,'Idli','Steamed idli',79.00,TRUE),
(5,4,'Vada','Medu vada',89.00,TRUE),
(5,4,'Uttapam','Vegetable uttapam',159.00,TRUE),
(5,8,'Filter Coffee','South Indian coffee',69.00,TRUE),

-- ===========================
-- Chinese Wok
-- ===========================

(6,5,'Veg Fried Rice','Chinese fried rice',199.00,TRUE),
(6,5,'Hakka Noodles','Veg hakka noodles',219.00,TRUE),
(6,5,'Manchurian','Veg manchurian',229.00,TRUE),
(6,5,'Spring Rolls','Crispy spring rolls',179.00,TRUE),
(6,5,'Chilli Paneer','Spicy paneer',259.00,TRUE),
(6,8,'Lemon Soda','Fresh lemon soda',79.00,TRUE),

-- ===========================
-- Hyderabad House
-- ===========================

(7,6,'Special Chicken Biryani','House special',399.00,TRUE),
(7,6,'Mutton Dum Biryani','Slow cooked biryani',499.00,TRUE),
(7,6,'Paneer Biryani','Paneer dum biryani',299.00,TRUE),
(7,6,'Chicken 65','Spicy chicken starter',279.00,TRUE),
(7,8,'Fresh Lime Soda','Fresh lime drink',69.00,TRUE),

-- ===========================
-- Kerala Kitchen
-- ===========================

(8,3,'Appam','Traditional appam',99.00,TRUE),
(8,3,'Veg Stew','Kerala vegetable stew',199.00,TRUE),
(8,3,'Kerala Parotta','Layered parotta',49.00,TRUE),
(8,3,'Malabar Curry','Traditional curry',279.00,TRUE),
(8,7,'Payasam','Kerala dessert',119.00,TRUE),
(8,8,'Tender Coconut Water','Fresh coconut water',79.00,TRUE);

-- ==========================================================
-- INVENTORY DATA
-- ==========================================================

INSERT INTO Inventory
(Restaurant_ID, Ingredient_Name, Available_Quantity, Unit, Minimum_Stock)

VALUES

-- ==========================
-- Pizza Hub
-- ==========================

(1,'Pizza Dough',50,'pieces',10),
(1,'Mozzarella Cheese',25,'kg',5),
(1,'Tomato Sauce',30,'L',5),
(1,'Capsicum',15,'kg',3),
(1,'Onion',20,'kg',5),
(1,'Paneer',12,'kg',3),
(1,'Olives',8,'kg',2),
(1,'Mushroom',10,'kg',2),

-- ==========================
-- Burger Point
-- ==========================

(2,'Burger Bun',80,'pieces',20),
(2,'Veg Patty',50,'pieces',10),
(2,'Cheese Slice',120,'pieces',20),
(2,'French Fries',30,'kg',5),
(2,'Mayonnaise',15,'L',3),
(2,'Lettuce',10,'kg',2),
(2,'Tomato',18,'kg',4),

-- ==========================
-- Spice Villa
-- ==========================

(3,'Paneer',30,'kg',5),
(3,'Butter',20,'kg',4),
(3,'Cream',15,'L',3),
(3,'Rice',100,'kg',20),
(3,'Dal',80,'kg',15),
(3,'Cooking Oil',50,'L',10),
(3,'Mixed Spices',25,'kg',5),

-- ==========================
-- Royal Biryani
-- ==========================

(4,'Chicken',70,'kg',15),
(4,'Mutton',40,'kg',8),
(4,'Basmati Rice',150,'kg',25),
(4,'Curd',25,'L',5),
(4,'Mint Leaves',10,'kg',2),
(4,'Biryani Masala',30,'kg',5),

-- ==========================
-- South Delight
-- ==========================

(5,'Dosa Batter',120,'L',20),
(5,'Idli Batter',100,'L',20),
(5,'Coconut',80,'pieces',15),
(5,'Sambar Powder',25,'kg',5),
(5,'Urad Dal',40,'kg',10),
(5,'Rice Flour',50,'kg',10),

-- ==========================
-- Chinese Wok
-- ==========================

(6,'Noodles',60,'kg',10),
(6,'Soy Sauce',30,'L',5),
(6,'Vinegar',25,'L',5),
(6,'Spring Onion',18,'kg',4),
(6,'Cabbage',20,'kg',5),
(6,'Carrot',25,'kg',5),

-- ==========================
-- Hyderabad House
-- ==========================

(7,'Chicken',90,'kg',20),
(7,'Mutton',60,'kg',10),
(7,'Basmati Rice',180,'kg',30),
(7,'Yogurt',30,'L',5),
(7,'Green Chilli',15,'kg',3),
(7,'Biryani Masala',40,'kg',8),

-- ==========================
-- Kerala Kitchen
-- ==========================

(8,'Rice Flour',45,'kg',10),
(8,'Coconut Milk',35,'L',5),
(8,'Curry Leaves',10,'kg',2),
(8,'Coconut Oil',25,'L',5),
(8,'Black Pepper',15,'kg',3),
(8,'Banana',60,'pieces',10);
-- ==========================================================
-- INVENTORY TRANSACTIONS
-- ==========================================================

INSERT INTO Inventory_Transaction
(Inventory_ID,
 Quantity_Changed,
 Transaction_Type,
 Remarks)

VALUES

(1,50,'Restock','Initial Stock'),
(2,25,'Restock','Initial Stock'),
(3,30,'Restock','Initial Stock'),
(4,15,'Restock','Initial Stock'),
(5,20,'Restock','Initial Stock'),
(6,12,'Restock','Initial Stock'),
(7,8,'Restock','Initial Stock'),
(8,10,'Restock','Initial Stock'),

(9,80,'Restock','Initial Stock'),
(10,50,'Restock','Initial Stock'),
(11,120,'Restock','Initial Stock'),
(12,30,'Restock','Initial Stock'),
(13,15,'Restock','Initial Stock'),
(14,10,'Restock','Initial Stock'),
(15,18,'Restock','Initial Stock'),

(16,30,'Restock','Initial Stock'),
(17,20,'Restock','Initial Stock'),
(18,15,'Restock','Initial Stock'),
(19,100,'Restock','Initial Stock'),
(20,80,'Restock','Initial Stock'),

(21,70,'Restock','Initial Stock'),
(22,40,'Restock','Initial Stock'),
(23,150,'Restock','Initial Stock'),
(24,25,'Restock','Initial Stock'),
(25,10,'Restock','Initial Stock'),

(26,120,'Restock','Initial Stock'),
(27,100,'Restock','Initial Stock'),
(28,80,'Restock','Initial Stock'),
(29,25,'Restock','Initial Stock'),
(30,40,'Restock','Initial Stock'),

(31,60,'Restock','Initial Stock'),
(32,30,'Restock','Initial Stock'),
(33,25,'Restock','Initial Stock'),
(34,18,'Restock','Initial Stock'),
(35,20,'Restock','Initial Stock'),

(36,90,'Restock','Initial Stock'),
(37,60,'Restock','Initial Stock'),
(38,180,'Restock','Initial Stock'),
(39,30,'Restock','Initial Stock'),
(40,15,'Restock','Initial Stock'),

(41,45,'Restock','Initial Stock'),
(42,35,'Restock','Initial Stock'),
(43,10,'Restock','Initial Stock'),
(44,25,'Restock','Initial Stock'),
(45,15,'Restock','Initial Stock');

-- ==========================================================
-- COUPON DATA
-- ==========================================================

INSERT INTO Coupon
(Coupon_Code, Description, Discount_Type, Discount_Value,
Minimum_Order, Maximum_Discount, Expiry_Date, Maximum_Uses, Active)

VALUES

('WELCOME50','50% off for first order','Percentage',50,300,200,'2027-12-31',1,TRUE),

('SAVE100','Flat ₹100 Off','Flat',100,500,NULL,'2027-12-31',5,TRUE),

('PIZZA20','20% Off on Pizza','Percentage',20,400,150,'2027-10-31',10,TRUE),

('BIRYANI25','25% Off on Biryani','Percentage',25,500,200,'2027-09-30',10,TRUE),

('FREEDESSERT','Flat ₹80 Off','Flat',80,350,NULL,'2027-12-31',3,TRUE),

('WEEKEND15','15% Weekend Offer','Percentage',15,400,100,'2027-12-31',50,TRUE),

('FESTIVE30','30% Festive Discount','Percentage',30,600,300,'2027-12-31',20,TRUE),

('NEWUSER','Flat ₹150 Off','Flat',150,700,NULL,'2027-12-31',1,TRUE),

('SUMMER10','10% Summer Offer','Percentage',10,250,75,'2027-08-31',100,TRUE),

('SPECIAL40','40% Special Discount','Percentage',40,800,350,'2027-12-31',5,TRUE);

-- ==========================================================
-- CUSTOMER COUPONS
-- ==========================================================

INSERT INTO Customer_Coupon
(Customer_ID, Coupon_ID, Used, Used_Date)

VALUES

(1,1,TRUE,'2026-07-20 12:15:00'),

(2,2,FALSE,NULL),

(3,3,FALSE,NULL),

(4,4,TRUE,'2026-07-18 18:40:00'),

(5,5,FALSE,NULL),

(6,6,FALSE,NULL),

(7,7,FALSE,NULL),

(8,8,TRUE,'2026-07-12 20:30:00'),

(9,9,FALSE,NULL),

(10,10,FALSE,NULL);

-- ==========================================================
-- DELIVERY PERSON
-- ==========================================================

INSERT INTO Delivery_Person
(First_Name,
 Last_Name,
 Phone_Number,
 Email,
 Vehicle_Type,
 Vehicle_Number,
 License_Number,
 Availability_Status,
 Rating,
 Total_Deliveries)

VALUES

('Ramesh','Kumar','9000001001','ramesh@gmail.com',
'Bike','DL01AB1234','DL123456','Available',4.8,320),

('Suresh','Patel','9000001002','suresh@gmail.com',
'Scooter','MH02CD5678','MH223344','Assigned',4.6,280),

('Naresh','Sharma','9000001003','naresh@gmail.com',
'Bike','RJ14EF9012','RJ445566','Available',4.9,410),

('Vikram','Singh','9000001004','vikram@gmail.com',
'Bike','UP16GH3456','UP778899','Offline',4.5,195),

('Amit','Das','9000001005','amitd@gmail.com',
'Scooter','WB20JK7890','WB112233','Available',4.7,360),

('Faizan','Khan','9000001006','faizan@gmail.com',
'Bike','TS09LM4321','TS556677','Assigned',4.4,210),

('Joseph','Mathew','9000001007','joseph@gmail.com',
'Car','KL07PQ7654','KL998877','Available',4.9,520),

('Karthik','Iyer','9000001008','karthik@gmail.com',
'Bike','TN10RS2345','TN667788','Available',4.6,260),

('Imran','Ali','9000001009','imran@gmail.com',
'Scooter','KA03XY5432','KA111222','Assigned',4.8,330),

('Deepak','Jain','9000001010','deepak@gmail.com',
'Bike','GJ05UV6789','GJ444555','Available',4.7,290);

-- ==========================================================
-- ORDERS
-- ==========================================================

INSERT INTO Orders
(Customer_ID, Restaurant_ID, Coupon_ID, Order_Date,
Status, Total_Amount, Delivery_Address, Special_Instructions)

VALUES

(1,1,1,'2026-07-20 12:15:00','Delivered',498.00,
'Connaught Place, Delhi','Extra cheese'),

(2,2,NULL,'2026-07-20 13:30:00','Delivered',298.00,
'Bandra West, Mumbai','No onion'),

(3,3,2,'2026-07-21 14:00:00','Delivered',507.00,
'MG Road, Pune','Less spicy'),

(4,4,4,'2026-07-21 19:15:00','Delivered',648.00,
'Banjara Hills, Hyderabad','Extra raita'),

(5,5,NULL,'2026-07-22 09:45:00','Delivered',228.00,
'T Nagar, Chennai',NULL),

(6,6,NULL,'2026-07-22 20:00:00','Delivered',478.00,
'MG Road, Pune','Extra sauce'),

(7,7,6,'2026-07-23 13:10:00','Preparing',568.00,
'Civil Lines, Delhi','Medium spicy'),

(8,8,NULL,'2026-07-23 18:45:00','Out_For_Delivery',367.00,
'Marine Drive, Kochi',NULL),

(9,1,3,'2026-07-23 20:10:00','Placed',578.00,
'T Nagar, Chennai','Thin crust'),

(10,2,NULL,'2026-07-24 11:25:00','Delivered',268.00,
'Park Street, Kolkata','Extra ketchup'),

(1,3,NULL,'2026-07-24 14:15:00','Delivered',458.00,
'Connaught Place, Delhi',NULL),

(2,5,NULL,'2026-07-24 09:30:00','Delivered',238.00,
'Bandra West, Mumbai','Crispy dosa'),

(3,6,NULL,'2026-07-24 20:20:00','Preparing',418.00,
'MG Road, Pune','No garlic'),

(4,7,4,'2026-07-25 13:15:00','Placed',699.00,
'Banjara Hills, Hyderabad','Extra gravy'),

(5,8,NULL,'2026-07-25 19:00:00','Confirmed',398.00,
'T Nagar, Chennai',NULL),

(6,1,NULL,'2026-07-25 20:30:00','Delivered',748.00,
'MG Road, Pune','Stuffed crust'),

(7,2,NULL,'2026-07-25 21:00:00','Cancelled',179.00,
'Civil Lines, Delhi',''),

(8,4,5,'2026-07-26 13:00:00','Placed',599.00,
'Marine Drive, Kochi','Extra spicy'),

(9,5,NULL,'2026-07-26 08:45:00','Confirmed',248.00,
'T Nagar, Chennai',NULL),

(10,6,NULL,'2026-07-26 19:45:00','Preparing',459.00,
'Park Street, Kolkata','Extra Manchurian');

-- ==========================================================
-- ORDER ITEMS
-- ==========================================================

INSERT INTO Order_Item
(Order_ID, Item_ID, Quantity, Unit_Price, Subtotal)

VALUES

-- Order 1
(1,1,1,249.00,249.00),
(1,6,1,129.00,129.00),
(1,7,2,60.00,120.00),

-- Order 2
(2,9,1,129.00,129.00),
(2,13,1,99.00,99.00),
(2,15,1,119.00,119.00),

-- Order 3
(3,16,1,269.00,269.00),
(3,18,2,49.00,98.00),
(3,22,1,89.00,89.00),

-- Order 4
(4,23,1,349.00,349.00),
(4,27,1,299.00,299.00),

-- Order 5
(5,30,1,139.00,139.00),
(5,34,1,89.00,89.00),

-- Order 6
(6,36,1,199.00,199.00),
(6,37,1,219.00,219.00),
(6,41,1,60.00,60.00),

-- Order 7
(7,42,1,399.00,399.00),
(7,45,1,69.00,69.00),

-- Order 8
(8,46,2,99.00,198.00),
(8,47,1,199.00,199.00),

-- Order 9
(9,2,1,349.00,349.00),
(9,5,1,449.00,449.00),

-- Order 10
(10,10,1,169.00,169.00),
(10,14,1,149.00,149.00),

-- Order 11
(11,17,1,189.00,189.00),
(11,20,1,289.00,289.00),

-- Order 12
(12,31,1,99.00,99.00),
(12,35,2,69.00,138.00),

-- Order 13
(13,39,1,229.00,229.00),
(13,40,1,179.00,179.00),

-- Order 14
(14,43,1,499.00,499.00),
(14,44,1,279.00,279.00),

-- Order 15
(15,48,2,49.00,98.00),
(15,49,1,279.00,279.00),

-- Order 16
(16,3,1,399.00,399.00),
(16,4,1,429.00,429.00),

-- Order 17
(17,11,1,199.00,199.00),

-- Order 18
(18,24,1,449.00,449.00),
(18,28,1,79.00,79.00),

-- Order 19
(19,32,1,79.00,79.00),
(19,34,1,89.00,89.00),

-- Order 20
(20,38,1,219.00,219.00),
(20,39,1,229.00,229.00);

-- ==========================================================
-- PAYMENT DATA
-- ==========================================================

INSERT INTO Payment
(Order_ID, Payment_Method, Payment_Status,
Transaction_Reference, Amount_Paid, Payment_Date)

VALUES

(1,'UPI','Completed','TXN100001',548.00,'2026-07-20 12:20:00'),

(2,'Card','Completed','TXN100002',298.00,'2026-07-20 13:35:00'),

(3,'Card','Completed','TXN100003',507.00,'2026-07-21 14:05:00'),

(4,'UPI','Completed','TXN100004',648.00,'2026-07-21 19:20:00'),

(5,'Cash','Completed','TXN100005',228.00,'2026-07-22 09:50:00'),

(6,'NetBanking','Completed','TXN100006',478.00,'2026-07-22 20:05:00'),

(7,'UPI','Pending','TXN100007',568.00,NULL),

(8,'Card','Pending','TXN100008',367.00,NULL),

(9,'UPI','Pending','TXN100009',578.00,NULL),

(10,'Cash','Completed','TXN100010',268.00,'2026-07-24 11:30:00'),

(11,'Card','Completed','TXN100011',458.00,'2026-07-24 14:20:00'),

(12,'UPI','Completed','TXN100012',238.00,'2026-07-24 09:35:00'),

(13,'UPI','Pending','TXN100013',418.00,NULL),

(14,'Card','Pending','TXN100014',699.00,NULL),

(15,'Cash','Completed','TXN100015',398.00,'2026-07-25 19:05:00'),

(16,'Card','Completed','TXN100016',748.00,'2026-07-25 20:35:00'),

(17,'UPI','Refunded','TXN100017',179.00,NULL),

(18,'UPI','Pending','TXN100018',599.00,NULL),

(19,'Card','Completed','TXN100019',248.00,'2026-07-26 08:50:00'),

(20,'NetBanking','Pending','TXN100020',459.00,NULL);
-- ==========================================================
-- DELIVERY ASSIGNMENT
-- ==========================================================

INSERT INTO Delivery_Assignment
(Order_ID, Delivery_ID, Assigned_Time, Picked_Up_Time, Delivered_Time, Delivery_Status)

VALUES

(1,1,'2026-07-20 12:20:00','2026-07-20 12:35:00','2026-07-20 13:05:00','Delivered'),

(2,2,'2026-07-20 13:35:00','2026-07-20 13:50:00','2026-07-20 14:15:00','Delivered'),

(3,3,'2026-07-21 14:05:00','2026-07-21 14:20:00','2026-07-21 14:55:00','Delivered'),

(4,4,'2026-07-21 19:20:00','2026-07-21 19:35:00','2026-07-21 20:10:00','Delivered'),

(5,5,'2026-07-22 09:50:00','2026-07-22 10:00:00','2026-07-22 10:30:00','Delivered'),

(6,6,'2026-07-22 20:05:00','2026-07-22 20:20:00','2026-07-22 20:50:00','Delivered'),

(7,7,'2026-07-23 13:15:00',NULL,NULL,'Assigned'),

(8,8,'2026-07-23 18:50:00','2026-07-23 19:05:00',NULL,'Picked_Up'),

(9,9,'2026-07-23 20:10:00',NULL,NULL,'Assigned'),

(10,10,'2026-07-24 11:30:00','2026-07-24 11:45:00','2026-07-24 12:10:00','Delivered'),

(11,1,'2026-07-24 14:20:00','2026-07-24 14:35:00','2026-07-24 15:05:00','Delivered'),

(12,2,'2026-07-24 09:35:00','2026-07-24 09:50:00','2026-07-24 10:15:00','Delivered'),

(13,3,'2026-07-24 20:25:00',NULL,NULL,'Assigned'),

(14,4,'2026-07-25 13:20:00',NULL,NULL,'Assigned'),

(15,5,'2026-07-25 19:05:00','2026-07-25 19:20:00','2026-07-25 19:50:00','Delivered'),

(16,6,'2026-07-25 20:35:00','2026-07-25 20:50:00','2026-07-25 21:25:00','Delivered'),

(18,8,'2026-07-26 13:05:00',NULL,NULL,'Assigned'),

(19,9,'2026-07-26 08:50:00','2026-07-26 09:05:00',NULL,'Picked_Up'),

(20,10,'2026-07-26 19:50:00',NULL,NULL,'Assigned');

-- ==========================================================
-- REVIEW DATA
-- ==========================================================

INSERT INTO Review
(Customer_ID, Restaurant_ID, Order_ID, Rating, Comment, Review_Date)

VALUES

(1,1,1,5,
'Excellent pizza and very fast delivery.',
'2026-07-20 13:20:00'),

(2,2,2,4,
'Burger was fresh and fries were crispy.',
'2026-07-20 14:30:00'),

(3,3,3,5,
'Paneer Butter Masala was delicious.',
'2026-07-21 15:10:00'),

(4,4,4,5,
'Authentic biryani with generous quantity.',
'2026-07-21 20:25:00'),

(5,5,5,4,
'Masala dosa tasted great.',
'2026-07-22 10:40:00'),

(6,6,6,5,
'Excellent noodles and quick service.',
'2026-07-22 21:00:00'),

(8,8,8,4,
'Loved the Kerala cuisine.',
'2026-07-23 20:00:00'),

(10,2,10,4,
'Cheese burger was worth the price.',
'2026-07-24 12:15:00'),

(1,3,11,5,
'Food quality was excellent.',
'2026-07-24 15:20:00'),

(2,5,12,4,
'Breakfast arrived hot and fresh.',
'2026-07-24 10:30:00'),

(5,8,15,5,
'One of the best meals I have had.',
'2026-07-25 20:10:00'),

(6,1,16,5,
'Pizza crust was perfectly baked.',
'2026-07-25 21:40:00');
