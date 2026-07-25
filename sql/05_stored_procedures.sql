DELIMITER $$

CREATE PROCEDURE GetCustomerOrders(IN p_customer_id INT)
BEGIN
    SELECT
        o.Order_ID,
        r.Restaurant_Name,
        o.Order_Date,
        o.Status,
        o.Total_Amount
    FROM Orders o
    JOIN Restaurant r
        ON o.Restaurant_ID = r.Restaurant_ID
    WHERE o.Customer_ID = p_customer_id
    ORDER BY o.Order_Date DESC;
END$$

DELIMITER ;

DELIMITER $$

CREATE PROCEDURE GetRestaurantRevenue(IN p_restaurant_id INT)
BEGIN
    SELECT
        r.Restaurant_Name,
        COUNT(o.Order_ID) AS Total_Orders,
        SUM(o.Total_Amount) AS Revenue
    FROM Restaurant r
    LEFT JOIN Orders o
        ON r.Restaurant_ID = o.Restaurant_ID
    WHERE r.Restaurant_ID = p_restaurant_id
      AND o.Status='Delivered'
    GROUP BY r.Restaurant_Name;
END$$

DELIMITER ;

DELIMITER $$

CREATE PROCEDURE LowStockReport()
BEGIN
    SELECT
        Restaurant_ID,
        Ingredient_Name,
        Available_Quantity,
        Minimum_Stock
    FROM Inventory
    WHERE Available_Quantity<=Minimum_Stock;
END$$

DELIMITER ;

DELIMITER $$

CREATE PROCEDURE UpdatePaymentStatus
(
    IN p_payment_id INT,
    IN p_status ENUM('Pending','Completed','Failed','Refunded')
)
BEGIN

UPDATE Payment
SET Payment_Status=p_status
WHERE Payment_ID=p_payment_id;

END$$

DELIMITER ;

DELIMITER $$

CREATE PROCEDURE AssignDelivery
(
IN p_order INT,
IN p_delivery INT
)

BEGIN

UPDATE Delivery_Assignment

SET Delivery_ID=p_delivery,
Delivery_Status='Assigned',
Assigned_Time=NOW()

WHERE Order_ID=p_order;

END$$

DELIMITER ;

DELIMITER $$

CREATE PROCEDURE UpdateOrderStatus
(
IN p_order INT,
IN p_status VARCHAR(30)
)

BEGIN

UPDATE Orders

SET Status=p_status

WHERE Order_ID=p_order;

END$$

DELIMITER ;

DELIMITER $$

CREATE PROCEDURE CustomerSpending(IN p_customer INT)

BEGIN

SELECT

SUM(Total_Amount) AS Total_Spent

FROM Orders

WHERE Customer_ID=p_customer;

END$$

DELIMITER ;

DELIMITER $$

CREATE PROCEDURE RestaurantMenu(IN p_restaurant INT)

BEGIN

SELECT

Item_Name,
Price,
Availability

FROM Menu_Item

WHERE Restaurant_ID=p_restaurant;

END$$

DELIMITER ;

DELIMITER $$

CREATE PROCEDURE PendingDeliveries()

BEGIN

SELECT

Order_ID,
Delivery_ID,
Delivery_Status

FROM Delivery_Assignment

WHERE Delivery_Status<>'Delivered';

END$$

DELIMITER ;

DELIMITER $$

CREATE PROCEDURE CustomerReviews(IN p_customer INT)

BEGIN

SELECT

Rating,
Comment,
Review_Date

FROM Review

WHERE Customer_ID=p_customer;

END$$

DELIMITER ;

