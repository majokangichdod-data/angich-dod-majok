use ecommerce;

SELECT*
FROM sales;

-- How many products in total were chairs?
SELECT
Product_Name,
Category,
Sales
FROM sales
WHERE Produt_Name LIKE '%Chair%';

-- 2. Create a new column that combines Customer Name and City into a single label.
SELECT 
CustomerName,City,
CONCAT(CustomerName, ' - ', City) AS CustomerLabel
FROM customers;



-- 3. Find all states whose names start with the letter “C”.
SELECT *
FROM states
WHERE state_name LIKE 'C%';

-- 4. Calculate the profit margin (Profit ÷ Sales × 100) for each product and round it to 2 decimals.
SELECT 
Product_ID,
Product_Name,
ROUND((Profit / Sales) * 100, 2) AS Profit_Margin
FROM 
Products;
-- 5. Find the average discount given per order and round it to 2 decimals.
SELECT 
ROUND(AVG(Discount), 2) AS avg_discount_per_order
FROM 
orders;

-- 6. Identify the top 5 orders with the highest total sales.
SELECT Order_ID, SUM(Sale) AS Total_Sales
FROM orders
GROUP BY Order_ID
ORDER BY Total_Sales DESC
LIMIT 5;

-- Calculate monthly total sales and profit using month names; which month had the highest sales?
SELECT 
DATENAME(MONTH, OrderDate) AS MonthName,
SUM(Sale) AS TotalSales,
SUM(Profit) AS TotalProfit
FROM orders
GROUP BY DATENAME(MONTH, OrderDate), MONTH(OrderDate)
ORDER BY SUM(Sale) DESC;

-- 8. Determine which year had the highest profit.
SELECT 
YEAR(OrderDate) AS Year,
SUM(Profit) AS Total_Profit
FROM sales
GROUP BY YEAR(OrderDate)
ORDER BY Total_Profit DESC
LIMIT 1;

-- Find the average shipping days (DATEDIFF (Ship Date, Order Date)) per category.
SELECT 
Category,
AVG(DATEDIFF(ShipDate, OrderDate)) AS AvgShippingDays
FROM 
sales
GROUP BY 
Category;

-- 10. Count how many orders were placed in the last 30 days (assume today is 3rd April 2017).
SELECT COUNT(*) AS Orders_Last_30_Days
FROM Sales
WHERE OrderDate >= DATEADD(DAY, -30, '2017-04-03')
AND OrderDordersate <= '2017-04-03';
