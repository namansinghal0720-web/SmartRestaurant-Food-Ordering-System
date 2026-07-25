CREATE TABLE Customer(
    Customer_ID INT AUTO_INCREMENT PRIMARY KEY,

    First_Name VARCHAR(50) NOT NULL,
    Last_Name VARCHAR(50) NOT NULL,

    Email VARCHAR(100) NOT NULL UNIQUE,
    Phone_Number VARCHAR(15) NOT NULL UNIQUE,

    Password VARCHAR(255) NOT NULL,

    Address_Line1 VARCHAR(150) NOT NULL,
    City VARCHAR(50) NOT NULL,
    State VARCHAR(50),
    Postal_Code VARCHAR(10),

    Registration_Date DATETIME DEFAULT CURRENT_TIMESTAMP,

    Loyalty_Points INT DEFAULT 0
);

CREATE TABLE Restaurant(

    Restaurant_ID INT AUTO_INCREMENT PRIMARY KEY,

    Restaurant_Name VARCHAR(100) NOT NULL,

    Phone_Number VARCHAR(15) UNIQUE,

    Email VARCHAR(100) UNIQUE,

    Address VARCHAR(150),

    City VARCHAR(50),

    Cuisine_Type VARCHAR(50),

    Opening_Time TIME,

    Closing_Time TIME,

    Average_Rating DECIMAL(3,2) DEFAULT 0,

    Status ENUM('Open','Closed') DEFAULT 'Open'
);

CREATE TABLE Restaurant_Manager(

    Manager_ID INT AUTO_INCREMENT PRIMARY KEY,

    Restaurant_ID INT NOT NULL,

    Manager_Name VARCHAR(100) NOT NULL,

    Phone_Number VARCHAR(15),

    Email VARCHAR(100),

    FOREIGN KEY(Restaurant_ID)
    REFERENCES Restaurant(Restaurant_ID)
    ON DELETE CASCADE
);

CREATE TABLE Category(

    Category_ID INT AUTO_INCREMENT PRIMARY KEY,

    Category_Name VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE Menu_Item(

    Item_ID INT AUTO_INCREMENT PRIMARY KEY,

    Restaurant_ID INT NOT NULL,

    Category_ID INT NOT NULL,

    Item_Name VARCHAR(100) NOT NULL,

    Description VARCHAR(255),

    Price DECIMAL(8,2) NOT NULL,

    Availability BOOLEAN DEFAULT TRUE,

    FOREIGN KEY(Restaurant_ID)
    REFERENCES Restaurant(Restaurant_ID)
    ON DELETE CASCADE,

    FOREIGN KEY(Category_ID)
    REFERENCES Category(Category_ID)
);

CREATE TABLE Inventory (
    Inventory_ID INT AUTO_INCREMENT PRIMARY KEY,

    Restaurant_ID INT NOT NULL,

    Ingredient_Name VARCHAR(100) NOT NULL,

    Available_Quantity DECIMAL(10,2) NOT NULL DEFAULT 0,

    Unit ENUM('kg','g','L','ml','pieces') NOT NULL,

    Minimum_Stock DECIMAL(10,2) NOT NULL DEFAULT 0,

    Last_Updated DATETIME DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_inventory_restaurant
        FOREIGN KEY (Restaurant_ID)
        REFERENCES Restaurant(Restaurant_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT chk_inventory_quantity
        CHECK (Available_Quantity >= 0),

    CONSTRAINT chk_minimum_stock
        CHECK (Minimum_Stock >= 0)
);

CREATE TABLE Inventory_Transaction (

    Transaction_ID INT AUTO_INCREMENT PRIMARY KEY,

    Inventory_ID INT NOT NULL,

    Quantity_Changed DECIMAL(10,2) NOT NULL,

    Transaction_Type ENUM(
        'Restock',
        'Order',
        'Waste',
        'Adjustment'
    ) NOT NULL,

    Transaction_Date DATETIME DEFAULT CURRENT_TIMESTAMP,

    Remarks VARCHAR(255),

    CONSTRAINT fk_inventory_transaction
        FOREIGN KEY (Inventory_ID)
        REFERENCES Inventory(Inventory_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Coupon (

    Coupon_ID INT AUTO_INCREMENT PRIMARY KEY,

    Coupon_Code VARCHAR(30) NOT NULL UNIQUE,

    Description VARCHAR(255),

    Discount_Type ENUM(
        'Percentage',
        'Flat'
    ) NOT NULL,

    Discount_Value DECIMAL(8,2) NOT NULL,

    Minimum_Order DECIMAL(10,2) DEFAULT 0,

    Maximum_Discount DECIMAL(10,2),

    Expiry_Date DATE NOT NULL,

    Maximum_Uses INT DEFAULT 1,

    Active BOOLEAN DEFAULT TRUE,

    CONSTRAINT chk_discount_value
        CHECK (Discount_Value > 0),

    CONSTRAINT chk_minimum_order
        CHECK (Minimum_Order >= 0),

    CONSTRAINT chk_maximum_uses
        CHECK (Maximum_Uses >= 1)
);


CREATE TABLE Customer_Coupon (

    Customer_Coupon_ID INT AUTO_INCREMENT PRIMARY KEY,

    Customer_ID INT NOT NULL,

    Coupon_ID INT NOT NULL,

    Used BOOLEAN DEFAULT FALSE,

    Used_Date DATETIME,

    CONSTRAINT fk_customer_coupon_customer
        FOREIGN KEY (Customer_ID)
        REFERENCES Customer(Customer_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_customer_coupon_coupon
        FOREIGN KEY (Coupon_ID)
        REFERENCES Coupon(Coupon_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT uq_customer_coupon
        UNIQUE (Customer_ID, Coupon_ID)
);

CREATE TABLE Orders (

    Order_ID INT AUTO_INCREMENT PRIMARY KEY,

    Customer_ID INT NOT NULL,

    Restaurant_ID INT NOT NULL,

    Coupon_ID INT NULL,

    Order_Date DATETIME DEFAULT CURRENT_TIMESTAMP,

    Status ENUM(
        'Placed',
        'Confirmed',
        'Preparing',
        'Ready',
        'Out_For_Delivery',
        'Delivered',
        'Cancelled'
    ) DEFAULT 'Placed',

    Total_Amount DECIMAL(10,2) NOT NULL DEFAULT 0,

    Delivery_Address VARCHAR(200) NOT NULL,

    Special_Instructions VARCHAR(255),

    CONSTRAINT fk_orders_customer
        FOREIGN KEY(Customer_ID)
        REFERENCES Customer(Customer_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_orders_restaurant
        FOREIGN KEY(Restaurant_ID)
        REFERENCES Restaurant(Restaurant_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_orders_coupon
        FOREIGN KEY(Coupon_ID)
        REFERENCES Coupon(Coupon_ID)
        ON DELETE SET NULL
        ON UPDATE CASCADE,

    CONSTRAINT chk_total_amount
        CHECK(Total_Amount >= 0)
);

CREATE TABLE Order_Item (

    Order_Item_ID INT AUTO_INCREMENT PRIMARY KEY,

    Order_ID INT NOT NULL,

    Item_ID INT NOT NULL,

    Quantity INT NOT NULL,

    Unit_Price DECIMAL(10,2) NOT NULL,

    Subtotal DECIMAL(10,2) NOT NULL,

    CONSTRAINT fk_orderitem_order
        FOREIGN KEY(Order_ID)
        REFERENCES Orders(Order_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_orderitem_item
        FOREIGN KEY(Item_ID)
        REFERENCES Menu_Item(Item_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT chk_quantity
        CHECK(Quantity > 0),

    CONSTRAINT chk_unit_price
        CHECK(Unit_Price >= 0),

    CONSTRAINT chk_subtotal
        CHECK(Subtotal >= 0)
);

CREATE TABLE Payment (

    Payment_ID INT AUTO_INCREMENT PRIMARY KEY,

    Order_ID INT NOT NULL,

    Payment_Method ENUM(
        'UPI',
        'Card',
        'Cash',
        'NetBanking',
        'Wallet'
    ) NOT NULL,

    Payment_Status ENUM(
        'Pending',
        'Completed',
        'Failed',
        'Refunded'
    ) DEFAULT 'Pending',

    Transaction_Reference VARCHAR(100) UNIQUE,

    Amount_Paid DECIMAL(10,2) NOT NULL,

    Payment_Date DATETIME DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_payment_order
        FOREIGN KEY(Order_ID)
        REFERENCES Orders(Order_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT chk_amount_paid
        CHECK(Amount_Paid >= 0)
);

CREATE TABLE Payment_History (

    History_ID INT AUTO_INCREMENT PRIMARY KEY,

    Payment_ID INT NOT NULL,

    Old_Status ENUM(
        'Pending',
        'Completed',
        'Failed',
        'Refunded'
    ),

    New_Status ENUM(
        'Pending',
        'Completed',
        'Failed',
        'Refunded'
    ) NOT NULL,

    Changed_At DATETIME DEFAULT CURRENT_TIMESTAMP,

    Changed_By VARCHAR(100),

    Remarks VARCHAR(255),

    CONSTRAINT fk_paymenthistory_payment
        FOREIGN KEY(Payment_ID)
        REFERENCES Payment(Payment_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);


CREATE TABLE Delivery_Person (

    Delivery_ID INT AUTO_INCREMENT PRIMARY KEY,

    First_Name VARCHAR(50) NOT NULL,

    Last_Name VARCHAR(50) NOT NULL,

    Phone_Number VARCHAR(15) NOT NULL UNIQUE,

    Email VARCHAR(100) UNIQUE,

    Vehicle_Type ENUM(
        'Bike',
        'Scooter',
        'Bicycle',
        'Car'
    ) NOT NULL,

    Vehicle_Number VARCHAR(20) NOT NULL UNIQUE,

    License_Number VARCHAR(30) UNIQUE,

    Availability_Status ENUM(
        'Available',
        'Assigned',
        'Offline'
    ) DEFAULT 'Available',

    Joining_Date DATE DEFAULT (CURRENT_DATE),

    Rating DECIMAL(3,2) DEFAULT 0.00,

    Total_Deliveries INT DEFAULT 0,

    CONSTRAINT chk_delivery_rating
        CHECK (Rating BETWEEN 0 AND 5),

    CONSTRAINT chk_total_deliveries
        CHECK (Total_Deliveries >= 0)
);

CREATE TABLE Delivery_Assignment (

    Assignment_ID INT AUTO_INCREMENT PRIMARY KEY,

    Order_ID INT NOT NULL UNIQUE,

    Delivery_ID INT NOT NULL,

    Assigned_Time DATETIME DEFAULT CURRENT_TIMESTAMP,

    Picked_Up_Time DATETIME,

    Delivered_Time DATETIME,

    Delivery_Status ENUM(
        'Assigned',
        'Picked_Up',
        'Delivered',
        'Cancelled'
    ) DEFAULT 'Assigned',

    CONSTRAINT fk_assignment_order
        FOREIGN KEY (Order_ID)
        REFERENCES Orders(Order_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_assignment_delivery
        FOREIGN KEY (Delivery_ID)
        REFERENCES Delivery_Person(Delivery_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Review (

    Review_ID INT AUTO_INCREMENT PRIMARY KEY,

    Customer_ID INT NOT NULL,

    Restaurant_ID INT NOT NULL,

    Order_ID INT NOT NULL,

    Rating INT NOT NULL,

    Comment VARCHAR(500),

    Review_Date DATETIME DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_review_customer
        FOREIGN KEY (Customer_ID)
        REFERENCES Customer(Customer_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_review_restaurant
        FOREIGN KEY (Restaurant_ID)
        REFERENCES Restaurant(Restaurant_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_review_order
        FOREIGN KEY (Order_ID)
        REFERENCES Orders(Order_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT chk_review_rating
        CHECK (Rating BETWEEN 1 AND 5),

    CONSTRAINT uq_customer_order_review
        UNIQUE(Customer_ID, Order_ID)
);

CREATE TABLE Menu_Item_Ingredient (

    Item_ID INT,

    Inventory_ID INT,

    Quantity_Required DECIMAL(8,2),

    PRIMARY KEY(Item_ID, Inventory_ID),

    FOREIGN KEY(Item_ID)
        REFERENCES Menu_Item(Item_ID)
        ON DELETE CASCADE,

    FOREIGN KEY(Inventory_ID)
        REFERENCES Inventory(Inventory_ID)
        ON DELETE CASCADE
);

ALTER TABLE Orders
ADD COLUMN Subtotal DECIMAL(10,2) DEFAULT 0 AFTER Status,
ADD COLUMN Discount_Amount DECIMAL(10,2) DEFAULT 0 AFTER Subtotal,
ADD COLUMN Delivery_Fee DECIMAL(10,2) DEFAULT 40 AFTER Discount_Amount,
ADD COLUMN Tax_Amount DECIMAL(10,2) DEFAULT 0 AFTER Delivery_Fee;

ALTER TABLE Orders
ADD CONSTRAINT chk_subtotal CHECK (Subtotal >= 0),
ADD CONSTRAINT chk_discount CHECK (Discount_Amount >= 0),
ADD CONSTRAINT chk_delivery_fee CHECK (Delivery_Fee >= 0),
ADD CONSTRAINT chk_tax CHECK (Tax_Amount >= 0);

CREATE TABLE Payment_Log
(
    Log_ID INT AUTO_INCREMENT PRIMARY KEY,

    Payment_ID INT,

    Old_Status VARCHAR(20),

    New_Status VARCHAR(20),

    Changed_At DATETIME DEFAULT CURRENT_TIMESTAMP
);