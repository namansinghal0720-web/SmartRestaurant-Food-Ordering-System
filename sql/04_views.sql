CREATE VIEW Customer_Order_History AS
SELECT
    o.Order_ID,
    CONCAT(c.First_Name,' ',c.Last_Name) AS Customer_Name,
    r.Restaurant_Name,
    o.Order_Date,
    o.Status,
    o.Total_Amount
FROM Orders o
JOIN Customer c
ON o.Customer_ID=c.Customer_ID
JOIN Restaurant r
ON o.Restaurant_ID=r.Restaurant_ID;

CREATE VIEW Restaurant_Revenue AS
SELECT
    r.Restaurant_ID,
    r.Restaurant_Name,
    COUNT(o.Order_ID) AS Total_Orders,
    SUM(o.Total_Amount) AS Total_Revenue
FROM Restaurant r
LEFT JOIN Orders o
ON r.Restaurant_ID=o.Restaurant_ID
WHERE o.Status='Delivered'
GROUP BY
r.Restaurant_ID,
r.Restaurant_Name;

CREATE VIEW Customer_Spending AS
SELECT
    c.Customer_ID,
    CONCAT(c.First_Name,' ',c.Last_Name) AS Customer_Name,
    COUNT(o.Order_ID) AS Orders_Placed,
    SUM(o.Total_Amount) AS Total_Spent
FROM Customer c
LEFT JOIN Orders o
ON c.Customer_ID=o.Customer_ID
GROUP BY
c.Customer_ID,
Customer_Name;

CREATE VIEW Top_Rated_Restaurants AS
SELECT
    r.Restaurant_ID,
    r.Restaurant_Name,
    ROUND(AVG(rv.Rating),2) AS Average_Rating,
    COUNT(rv.Review_ID) AS Total_Reviews
FROM Restaurant r
LEFT JOIN Review rv
ON r.Restaurant_ID=rv.Restaurant_ID
GROUP BY
r.Restaurant_ID,
r.Restaurant_Name;

CREATE VIEW Pending_Orders AS
SELECT
Order_ID,
Customer_ID,
Restaurant_ID,
Status,
Order_Date
FROM Orders
WHERE Status IN
('Placed',
'Confirmed',
'Preparing',
'Ready');

CREATE VIEW Delivery_Status_View AS
SELECT
da.Assignment_ID,
da.Order_ID,
dp.First_Name,
dp.Last_Name,
da.Delivery_Status,
da.Assigned_Time,
da.Delivered_Time
FROM Delivery_Assignment da
JOIN Delivery_Person dp
ON da.Delivery_ID=dp.Delivery_ID;

CREATE VIEW Inventory_Status AS
SELECT
Restaurant_ID,
Ingredient_Name,
Available_Quantity,
Minimum_Stock,
CASE
WHEN Available_Quantity<=Minimum_Stock
THEN 'Low Stock'
ELSE 'In Stock'
END AS Stock_Status
FROM Inventory;

CREATE VIEW Coupon_Usage AS
SELECT
cp.Coupon_Code,
COUNT(cc.Customer_ID) AS Customers_Assigned,
SUM(CASE
WHEN cc.Used=TRUE THEN 1
ELSE 0
END) AS Coupons_Used
FROM Coupon cp
LEFT JOIN Customer_Coupon cc
ON cp.Coupon_ID=cc.Coupon_ID
GROUP BY cp.Coupon_Code;

CREATE VIEW Payment_Summary AS
SELECT
Payment_Method,
Payment_Status,
COUNT(*) AS Total_Transactions,
SUM(Amount_Paid) AS Total_Amount
FROM Payment
GROUP BY
Payment_Method,
Payment_Status;

CREATE VIEW Best_Selling_Items AS
SELECT
m.Item_ID,
m.Item_Name,
SUM(oi.Quantity) AS Total_Sold
FROM Menu_Item m
JOIN Order_Item oi
ON m.Item_ID=oi.Item_ID
GROUP BY
m.Item_ID,
m.Item_Name
ORDER BY Total_Sold DESC;

