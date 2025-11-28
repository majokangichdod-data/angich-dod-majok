USE retail; 
SELECT*
FROM 
orders,products ,customers; 
-- sub querries in WHERE statement 
--  
-- Select 
SELECT
Orders.Order_ID,
Customers.Customer_Name,
Customers.City,
Orders.Sales
FROM Orders
INNER JOIN Customers
ON Orders.Customer_ID = Customers.Customer_ID;








-- SUb querries in FROM statement 
SELECT Category, sum(price) AS Total_price
FROM products
ORDER BY price_Difference DESC;

-- How much DO Products in Technolgy category cost 
SELECT category , Total_price
FORM 
(SELECT Category, sum(price)as Total_price 
from products
group by category)AS price_per_category 
WHERE category = `technology`;