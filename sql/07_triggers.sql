DELIMITER $$

CREATE TRIGGER trg_before_insert_order
BEFORE INSERT ON Orders
FOR EACH ROW
BEGIN
    IF NEW.Subtotal IS NULL THEN
        SET NEW.Subtotal = 0;
    END IF;

    IF NEW.Discount_Amount IS NULL THEN
        SET NEW.Discount_Amount = 0;
    END IF;

    IF NEW.Delivery_Fee IS NULL THEN
        SET NEW.Delivery_Fee = 40;
    END IF;

    IF NEW.Tax_Amount IS NULL THEN
        SET NEW.Tax_Amount = 0;
    END IF;

    SET NEW.Total_Amount =
        NEW.Subtotal
        - NEW.Discount_Amount
        + NEW.Delivery_Fee
        + NEW.Tax_Amount;
END$$

DELIMITER ;

DELIMITER $$

CREATE TRIGGER trg_after_order_delivered
AFTER UPDATE ON Orders
FOR EACH ROW
BEGIN
    IF OLD.Status <> 'Delivered'
       AND NEW.Status='Delivered' THEN

        UPDATE Customer

        SET Loyalty_Points =
        Loyalty_Points + FLOOR(NEW.Total_Amount/100)

        WHERE Customer_ID=NEW.Customer_ID;

    END IF;
END$$

DELIMITER ;

DELIMITER $$

CREATE TRIGGER trg_check_inventory
BEFORE UPDATE ON Inventory
FOR EACH ROW
BEGIN

IF NEW.Available_Quantity<0 THEN

SIGNAL SQLSTATE '45000'

SET MESSAGE_TEXT='Inventory cannot be negative';

END IF;

END$$

DELIMITER ;

DELIMITER $$

CREATE TRIGGER trg_update_rating
AFTER INSERT ON Review
FOR EACH ROW
BEGIN

UPDATE Restaurant

SET Average_Rating=

(
SELECT ROUND(AVG(Rating),2)

FROM Review

WHERE Restaurant_ID=NEW.Restaurant_ID
)

WHERE Restaurant_ID=NEW.Restaurant_ID;

END$$

DELIMITER ;

DELIMITER $$

CREATE TRIGGER trg_payment_log

AFTER UPDATE ON Payment

FOR EACH ROW

BEGIN

IF OLD.Payment_Status<>NEW.Payment_Status THEN

INSERT INTO Payment_Log

(Payment_ID,
Old_Status,
New_Status)

VALUES

(
NEW.Payment_ID,
OLD.Payment_Status,
NEW.Payment_Status
);

END IF;

END$$

DELIMITER ;

DELIMITER $$

CREATE TRIGGER trg_review_validation

BEFORE INSERT ON Review

FOR EACH ROW

BEGIN

IF NEW.Rating<1
OR NEW.Rating>5 THEN

SIGNAL SQLSTATE '45000'

SET MESSAGE_TEXT='Rating must be between 1 and 5';

END IF;

END$$

DELIMITER ;

DELIMITER $$

CREATE TRIGGER trg_payment_completed

BEFORE UPDATE ON Payment

FOR EACH ROW

BEGIN

IF OLD.Payment_Status<>'Completed'

AND NEW.Payment_Status='Completed'

AND NEW.Payment_Date IS NULL

THEN

SET NEW.Payment_Date=NOW();

END IF;

END$$

DELIMITER ;

DELIMITER $$

CREATE TRIGGER trg_delivery_status

AFTER UPDATE ON Delivery_Assignment

FOR EACH ROW

BEGIN

IF NEW.Delivery_Status='Delivered' THEN

UPDATE Delivery_Person

SET Availability_Status='Available'

WHERE Delivery_ID=NEW.Delivery_ID;

END IF;

END$$

DELIMITER ;