-- Place a new order
START TRANSACTION;

-- Step 1: Create Order
INSERT INTO Orders
(Customer_ID, Restaurant_ID, Coupon_ID, Status,
Subtotal, Discount_Amount, Delivery_Fee, Tax_Amount,
Total_Amount, Delivery_Address, Special_Instructions)

VALUES
(
2,
1,
NULL,
'Placed',
600,
50,
40,
30,
620,
'221B Baker Street',
'Extra Cheese'
);

SET @order_id = LAST_INSERT_ID();

-- Step 2: Add Items

INSERT INTO Order_Item
(Order_ID, Item_ID, Quantity, Unit_Price, Subtotal)

VALUES
(@order_id,1,2,250,500),
(@order_id,2,1,100,100);

-- Step 3: Reduce Inventory

UPDATE Inventory
SET Available_Quantity = Available_Quantity - 2
WHERE Restaurant_ID=1
AND Ingredient_Name='Cheese';

UPDATE Inventory
SET Available_Quantity = Available_Quantity - 1
WHERE Restaurant_ID=1
AND Ingredient_Name='Pizza Base';

-- Step 4: Payment

INSERT INTO Payment
(
Order_ID,
Payment_Method,
Payment_Status,
Transaction_Reference,
Amount_Paid
)

VALUES
(
@order_id,
'UPI',
'Completed',
CONCAT('TXN',@order_id),
620
);

COMMIT;

-- RollBack Example
START TRANSACTION;

UPDATE Customer
SET Loyalty_Points=Loyalty_Points+100
WHERE Customer_ID=3;

UPDATE Orders
SET Total_Amount=999999
WHERE Order_ID=3;

ROLLBACK;

-- Cancel AN ORDER
START TRANSACTION;

UPDATE Orders
SET Status='Cancelled'
WHERE Order_ID=9;

UPDATE Payment
SET Payment_Status='Refunded'
WHERE Order_ID=9;

UPDATE Delivery_Assignment
SET Delivery_Status='Cancelled'
WHERE Order_ID=9;

COMMIT;

-- Payment Failure
START TRANSACTION;

INSERT INTO Payment
(
Order_ID,
Payment_Method,
Payment_Status,
Transaction_Reference,
Amount_Paid
)

VALUES
(
15,
'Card',
'Failed',
'TXNFAILED001',
399
);

ROLLBACK;

-- Inventory Restock
START TRANSACTION;

UPDATE Inventory
SET Available_Quantity =
Available_Quantity + 50
WHERE Restaurant_ID=1;

INSERT INTO Inventory_Transaction
(
Inventory_ID,
Transaction_Type,
Quantity_Changed,
Remarks
)

SELECT
Inventory_ID,
'Restock',
50,
'Weekly Restock'
FROM Inventory
WHERE Restaurant_ID=1;

COMMIT;