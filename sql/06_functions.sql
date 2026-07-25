DELIMITER $$

CREATE FUNCTION CalculateGST
(
    p_amount DECIMAL(10,2)
)

RETURNS DECIMAL(10,2)

DETERMINISTIC

BEGIN

    RETURN ROUND(p_amount*0.05,2);

END$$

DELIMITER ;

DELIMITER $$

CREATE FUNCTION FinalBill
(
    p_subtotal DECIMAL(10,2),
    p_discount DECIMAL(10,2),
    p_delivery DECIMAL(10,2),
    p_tax DECIMAL(10,2)
)

RETURNS DECIMAL(10,2)

DETERMINISTIC

BEGIN

RETURN

ROUND
(
p_subtotal-p_discount+p_delivery+p_tax,
2
);

END$$

DELIMITER ;

DELIMITER $$

CREATE FUNCTION CustomerLevel
(
p_points INT
)

RETURNS VARCHAR(20)

DETERMINISTIC

BEGIN

RETURN

CASE

WHEN p_points>=1000 THEN 'Platinum'

WHEN p_points>=500 THEN 'Gold'

WHEN p_points>=200 THEN 'Silver'

ELSE 'Bronze'

END;

END$$

DELIMITER ;

DELIMITER $$

CREATE FUNCTION AverageRating
(
p_restaurant INT
)

RETURNS DECIMAL(3,2)

READS SQL DATA

BEGIN

DECLARE avg_rating DECIMAL(3,2);

SELECT AVG(Rating)

INTO avg_rating

FROM Review

WHERE Restaurant_ID=p_restaurant;

RETURN IFNULL(avg_rating,0);

END$$

DELIMITER ;

DELIMITER $$

CREATE FUNCTION TotalOrders
(
p_customer INT
)

RETURNS INT

READS SQL DATA

BEGIN

DECLARE cnt INT;

SELECT COUNT(*)

INTO cnt

FROM Orders

WHERE Customer_ID=p_customer;

RETURN cnt;

END$$

DELIMITER ;

DELIMITER $$

CREATE FUNCTION RestaurantRevenue
(
p_restaurant INT
)

RETURNS DECIMAL(10,2)

READS SQL DATA

BEGIN

DECLARE revenue DECIMAL(10,2);

SELECT IFNULL(SUM(Total_Amount),0)

INTO revenue

FROM Orders

WHERE Restaurant_ID=p_restaurant
AND Status='Delivered';

RETURN revenue;

END$$

DELIMITER ;

DELIMITER $$

CREATE FUNCTION DeliveryDuration
(
p_assignment INT
)

RETURNS INT

READS SQL DATA

BEGIN

DECLARE mins INT;

SELECT
TIMESTAMPDIFF
(
MINUTE,
Picked_Up_Time,
Delivered_Time
)

INTO mins

FROM Delivery_Assignment

WHERE Assignment_ID=p_assignment;

RETURN mins;

END$$

DELIMITER ;