-- Which region should the company prioritize for expansion based on profitability and revenue contribution?
SELECT Region,
SUM(Sales) AS Total_sales,
SUM(Profit) AS Total_Profit
FROM orders
GROUP BY Region
ORDER BY Total_Profit DESC;

-- Which shipping method is most popular, and which generates the highest average order value?
SELECT `Ship Mode`,
COUNT(`Order ID`) AS Order_number,
avg(Sales) AS Avg_sales
FROM Orders
GROUP BY `Ship mode`
ORDER BY avg_sales DESC;
-- The most popular one is standard class
-- Same Day generates the higest avarage order values

-- Are we giving too much discount to any segment, and how is it affecting profit?
SELECT Segment,
SUM(Profit) AS Total_Profit,
avg(Discount) AS Avg_Discount
FROM Orders
GROUP BY Segment
ORDER BY  Avg_Discount DESC;
-- The profit is fine

-- Which sub-categories are losing money, and what actions should the business consider?
SELECT `Sub-Category`,
SUM(Profit) AS Total_Profit
FROM Orders
GROUP BY `Sub-Category`
HAVING Total_Profit<0
ORDER BY Total_Profit ASC;
-- table, bookcases,supplies are losing money

-- Which states are the top revenue generators, and where should regional managers focus their efforts?
SELECT State,
SUM(Sales) AS total_Sales
FROM orders
GROUP BY State
ORDER BY total_Sales DESC
LIMIT 5;
-- california, New york,texas, washington,pennsyvania

-- Write a query to find categories where the average discount is above 15%. Which categories have high discounts, and is this hurting profitability?
SELECT Category,
avg(Discount) AS Avg_Discount,
SUM(Profit) AS Total_Profit
FROM orders
GROUP BY Category
HAVING avg_Discount> 0.15
ORDER BY Avg_Discount DESC; 
-- 17% on funiture is hurting our profitability



SELECT 
   `Sub-Category`,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    AVG(profit) AS avg_profit_per_order,
    COUNT(`Order ID`) AS order_count
FROM orders
WHERE region = 'West'
GROUP BY `Sub-Category`
HAVING SUM(profit) > 1000
ORDER BY total_profit DESC;
