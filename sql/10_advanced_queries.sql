-- Display all customers
SELECT * FROM Customer;

-- Customers from Delhi
SELECT *
FROM Customer
WHERE City='Delhi';

-- Restaurants serving Italian cuisine
SELECT Restaurant_Name,City
FROM Restaurant
WHERE Cuisine_Type='Italian';

-- Available menu items
SELECT Item_Name,Price
FROM Menu_Item
WHERE Availability=TRUE;

-- Orders placed today
SELECT *
FROM Orders
WHERE DATE(Order_Date)=CURDATE();

-- Customers with more than 100 loyalty points
SELECT
Customer_ID,
First_Name,
Loyalty_Points
FROM Customer
WHERE Loyalty_Points>100;

-- Restaurants ordered alphabetically
SELECT Restaurant_Name
FROM Restaurant
ORDER BY Restaurant_Name;

-- Top 5 expensive menu items
SELECT
Item_Name,
Price
FROM Menu_Item
ORDER BY Price DESC
LIMIT 5;

-- Pending payments
SELECT *
FROM Payment
WHERE Payment_Status='Pending';

-- Delivered orders
SELECT *
FROM Orders
WHERE Status='Delivered';

-- Total customers
SELECT COUNT(*) AS Total_Customers
FROM Customer;

-- Average menu price
SELECT AVG(Price)
FROM Menu_Item;

-- Maximum order amount
SELECT MAX(Total_Amount)
FROM Orders;

-- Minimum order amount
SELECT MIN(Total_Amount)
FROM Orders;

-- Total revenue
SELECT SUM(Total_Amount)
FROM Orders
WHERE Status='Delivered';

-- Orders per restaurant
SELECT
Restaurant_ID,
COUNT(*) TotalOrders
FROM Orders
GROUP BY Restaurant_ID;

-- Average rating
SELECT
Restaurant_ID,
AVG(Rating)
FROM Review
GROUP BY Restaurant_ID;

-- Highest spending customer
SELECT
Customer_ID,
SUM(Total_Amount) Spending
FROM Orders
GROUP BY Customer_ID
ORDER BY Spending DESC
LIMIT 1;

-- Revenue per restaurant
SELECT
Restaurant_ID,
SUM(Total_Amount)
FROM Orders
GROUP BY Restaurant_ID;

-- Completed payments
SELECT COUNT(*)
FROM Payment
WHERE Payment_Status='Completed';

-- Customer with order details
SELECT
c.First_Name,
o.Order_ID,
o.Total_Amount
FROM Customer c
JOIN Orders o
ON c.Customer_ID=o.Customer_ID;

-- Restaurant with orders
SELECT
r.Restaurant_Name,
o.Order_ID
FROM Restaurant r
JOIN Orders o
ON r.Restaurant_ID=o.Restaurant_ID;

-- Order with payment
SELECT
o.Order_ID,
p.Payment_Method,
p.Payment_Status
FROM Orders o
JOIN Payment p
ON o.Order_ID=p.Order_ID;

-- Order with delivery
SELECT
o.Order_ID,
d.Delivery_Status
FROM Orders o
JOIN Delivery_Assignment d
ON o.Order_ID=d.Order_ID;

-- Customer reviews
SELECT
c.First_Name,
r.Comment,
r.Rating
FROM Customer c
JOIN Review r
ON c.Customer_ID=r.Customer_ID;

-- Orders Above Average Amount
SELECT *
FROM Orders
WHERE Total_Amount >
(
    SELECT AVG(Total_Amount)
    FROM Orders
);

-- Customer(s) Who Spent the Most
SELECT
Customer_ID,
SUM(Total_Amount) AS Total_Spent
FROM Orders
GROUP BY Customer_ID
HAVING SUM(Total_Amount)=
(
    SELECT MAX(TotalSpent)
    FROM
    (
        SELECT SUM(Total_Amount) AS TotalSpent
        FROM Orders
        GROUP BY Customer_ID
    ) t
);

-- Restaurants Having Reviews
SELECT Restaurant_Name
FROM Restaurant
WHERE Restaurant_ID IN
(
    SELECT DISTINCT Restaurant_ID
    FROM Review
);

-- Customers Who Never Ordered
SELECT
Customer_ID,
First_Name,
Last_Name
FROM Customer
WHERE Customer_ID NOT IN
(
    SELECT Customer_ID
    FROM Orders
);

-- Highest Rated Restaurant
SELECT Restaurant_Name
FROM Restaurant
WHERE Restaurant_ID=
(
    SELECT Restaurant_ID
    FROM Review
    GROUP BY Restaurant_ID
    ORDER BY AVG(Rating) DESC
    LIMIT 1
);

-- Menu Items Costlier Than Average
SELECT
Item_Name,
Price
FROM Menu_Item
WHERE Price>
(
    SELECT AVG(Price)
    FROM Menu_Item
);

-- Orders Paid by UPI
SELECT *
FROM Orders
WHERE Order_ID IN
(
    SELECT Order_ID
    FROM Payment
    WHERE Payment_Method='UPI'
);

-- Restaurants Without Reviews
SELECT Restaurant_Name
FROM Restaurant
WHERE Restaurant_ID NOT IN
(
    SELECT Restaurant_ID
    FROM Review
);

-- Customers Having Pending Payments
SELECT *
FROM Customer
WHERE Customer_ID IN
(
    SELECT o.Customer_ID
    FROM Orders o
    JOIN Payment p
    ON o.Order_ID=p.Order_ID
    WHERE p.Payment_Status='Pending'
);

-- Most Expensive Menu Item
SELECT *
FROM Menu_Item
WHERE Price=
(
    SELECT MAX(Price)
    FROM Menu_Item
);

-- Customers Who Placed Orders
SELECT
Customer_ID,
First_Name
FROM Customer c
WHERE EXISTS
(
    SELECT 1
    FROM Orders o
    WHERE o.Customer_ID=c.Customer_ID
);

-- Restaurants With Delivered Orders
SELECT
Restaurant_Name
FROM Restaurant r
WHERE EXISTS
(
    SELECT 1
    FROM Orders o
    WHERE o.Restaurant_ID=r.Restaurant_ID
    AND o.Status='Delivered'
);

-- Customers With More Than One Order
SELECT
Customer_ID,
First_Name
FROM Customer c
WHERE
(
    SELECT COUNT(*)
    FROM Orders o
    WHERE o.Customer_ID=c.Customer_ID
)>1;

-- Restaurants Above Average Revenue
SELECT
Restaurant_Name
FROM Restaurant r
WHERE
(
    SELECT IFNULL(SUM(Total_Amount),0)
    FROM Orders o
    WHERE o.Restaurant_ID=r.Restaurant_ID
)>
(
    SELECT AVG(RestRevenue)
    FROM
    (
        SELECT SUM(Total_Amount) AS RestRevenue
        FROM Orders
        GROUP BY Restaurant_ID
    ) x
);

-- Customers With 5-Star Reviews
SELECT
First_Name
FROM Customer c
WHERE EXISTS
(
    SELECT 1
    FROM Review r
    WHERE r.Customer_ID=c.Customer_ID
    AND r.Rating=5
);

-- Orders Greater Than Any Order of Customer 1
SELECT *
FROM Orders
WHERE Total_Amount > ANY
(
    SELECT Total_Amount
    FROM Orders
    WHERE Customer_ID=1
);

-- Orders Greater Than All Orders of Customer 1
SELECT *
FROM Orders
WHERE Total_Amount > ALL
(
    SELECT Total_Amount
    FROM Orders
    WHERE Customer_ID=1
);

-- Cheapest Menu Item of Every Restaurant
SELECT *
FROM Menu_Item m
WHERE Price <= ALL
(
    SELECT Price
    FROM Menu_Item
    WHERE Restaurant_ID=m.Restaurant_ID
);

-- Highest Order Per Customer
SELECT *
FROM Orders o
WHERE Total_Amount >= ALL
(
    SELECT Total_Amount
    FROM Orders
    WHERE Customer_ID=o.Customer_ID
);

-- Highest Rated Review Per Restaurant
SELECT *
FROM Review r
WHERE Rating >= ALL
(
    SELECT Rating
    FROM Review
    WHERE Restaurant_ID=r.Restaurant_ID
);

-- Customer Spending Using CTE
WITH CustomerSpending AS
(
    SELECT
        Customer_ID,
        SUM(Total_Amount) AS TotalSpent
    FROM Orders
    GROUP BY Customer_ID
)

SELECT
    c.Customer_ID,
    CONCAT(c.First_Name,' ',c.Last_Name) AS Customer_Name,
    cs.TotalSpent
FROM Customer c
JOIN CustomerSpending cs
ON c.Customer_ID=cs.Customer_ID
ORDER BY cs.TotalSpent DESC;

-- Restaurant Revenue Using CTE
WITH Revenue AS
(
    SELECT
        Restaurant_ID,
        SUM(Total_Amount) AS Revenue
    FROM Orders
    WHERE Status='Delivered'
    GROUP BY Restaurant_ID
)

SELECT
    r.Restaurant_Name,
    rv.Revenue
FROM Restaurant r
JOIN Revenue rv
ON r.Restaurant_ID=rv.Restaurant_ID
ORDER BY rv.Revenue DESC;

-- Average Restaurant Rating Using CTE
WITH AvgRating AS
(
    SELECT
        Restaurant_ID,
        ROUND(AVG(Rating),2) AS AverageRating
    FROM Review
    GROUP BY Restaurant_ID
)

SELECT
    r.Restaurant_Name,
    a.AverageRating
FROM Restaurant r
JOIN AvgRating a
ON r.Restaurant_ID=a.Restaurant_ID;

-- Customers With More Than One Order
WITH CustomerOrders AS
(
    SELECT
        Customer_ID,
        COUNT(*) AS TotalOrders
    FROM Orders
    GROUP BY Customer_ID
)

SELECT
    *
FROM CustomerOrders
WHERE TotalOrders>1;

-- Monthly Revenue
WITH MonthlyRevenue AS
(
    SELECT
        MONTH(Order_Date) AS MonthNo,
        SUM(Total_Amount) AS Revenue
    FROM Orders
    GROUP BY MONTH(Order_Date)
)

SELECT *
FROM MonthlyRevenue
ORDER BY MonthNo;

-- Top 5 Customers by Total Spending
SELECT
    c.Customer_ID,
    CONCAT(c.First_Name,' ',c.Last_Name) AS Customer_Name,
    SUM(o.Total_Amount) AS Total_Spent
FROM Customer c
JOIN Orders o
ON c.Customer_ID=o.Customer_ID
GROUP BY
c.Customer_ID,
Customer_Name
ORDER BY Total_Spent DESC
LIMIT 5;

-- Top 5 Restaurants by Revenue
SELECT
    r.Restaurant_Name,
    SUM(o.Total_Amount) AS Revenue
FROM Restaurant r
JOIN Orders o
ON r.Restaurant_ID=o.Restaurant_ID
WHERE o.Status='Delivered'
GROUP BY
r.Restaurant_ID,
r.Restaurant_Name
ORDER BY Revenue DESC
LIMIT 5;

-- Most Ordered Menu Items
SELECT
    m.Item_Name,
    SUM(oi.Quantity) AS Total_Ordered
FROM Menu_Item m
JOIN Order_Item oi
ON m.Item_ID=oi.Item_ID
GROUP BY
m.Item_ID,
m.Item_Name
ORDER BY Total_Ordered DESC;

-- Average Delivery Time
SELECT
ROUND(
AVG(
TIMESTAMPDIFF
(
MINUTE,
Picked_Up_Time,
Delivered_Time
)
),2
) AS Average_Delivery_Time_Minutes
FROM Delivery_Assignment
WHERE Delivered_Time IS NOT NULL;

-- Payment Method Usage
SELECT
Payment_Method,
COUNT(*) AS Total_Transactions,
SUM(Amount_Paid) AS Total_Amount
FROM Payment
GROUP BY Payment_Method
ORDER BY Total_Transactions DESC;

-- Low Stock Inventory
SELECT
Restaurant_ID,
Ingredient_Name,
Available_Quantity,
Minimum_Stock
FROM Inventory
WHERE Available_Quantity<=Minimum_Stock
ORDER BY Restaurant_ID;

-- Restaurant Performance Dashboard
SELECT
r.Restaurant_Name,
COUNT(o.Order_ID) AS Total_Orders,
SUM(o.Total_Amount) AS Revenue,
ROUND(AVG(rv.Rating),2) AS Average_Rating
FROM Restaurant r
LEFT JOIN Orders o
ON r.Restaurant_ID=o.Restaurant_ID
LEFT JOIN Review rv
ON r.Restaurant_ID=rv.Restaurant_ID
GROUP BY
r.Restaurant_ID,
r.Restaurant_Name;

-- Customer Loyalty Report
SELECT
Customer_ID,
CONCAT(First_Name,' ',Last_Name) AS Customer_Name,
Loyalty_Points,

CASE

WHEN Loyalty_Points>=1000 THEN 'Platinum'

WHEN Loyalty_Points>=500 THEN 'Gold'

WHEN Loyalty_Points>=200 THEN 'Silver'

ELSE 'Bronze'

END AS Membership_Level

FROM Customer

ORDER BY Loyalty_Points DESC;

-- Executive Dashboard
SELECT

(SELECT COUNT(*) FROM Customer) AS Total_Customers,

(SELECT COUNT(*) FROM Restaurant) AS Total_Restaurants,

(SELECT COUNT(*) FROM Orders) AS Total_Orders,

(SELECT IFNULL(SUM(Total_Amount),0)
 FROM Orders
 WHERE Status='Delivered') AS Total_Revenue,

(SELECT COUNT(*)
 FROM Payment
 WHERE Payment_Status='Completed') AS Successful_Payments,

(SELECT ROUND(AVG(Rating),2)
 FROM Review) AS Overall_Rating;