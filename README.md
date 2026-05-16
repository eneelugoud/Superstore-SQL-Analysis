sql-- ================================================
-- Superstore Sales Analysis
-- Tool: SQL Server Management Studio
-- Dataset: Superstore Sales (Kaggle)
-- Author: Neelima Polagoni
-- ================================================

-- 1. Total Revenue
SELECT SUM(Sales) AS Total_Revenue
FROM train

-- 2. Sales by Region
SELECT Region, 
       SUM(Sales) AS Total_Sales
FROM train
GROUP BY Region
ORDER BY Total_Sales DESC

-- 3. Top 5 Customers by Sales
SELECT TOP 5 Customer_Name,
       SUM(Sales) AS Total_Sales
FROM train
GROUP BY Customer_Name
ORDER BY Total_Sales DESC

-- 4. Sales by Category
SELECT Category,
       SUM(Sales) AS Total_Sales
FROM train
GROUP BY Category
ORDER BY Total_Sales DESC

-- 5. Sales by Month
SELECT MONTH(Order_Date) AS Month,
       SUM(Sales) AS Total_Sales
FROM train
GROUP BY MONTH(Order_Date)
ORDER BY Month ASC

-- 6. Top 10 Sub-Categories by Sales
SELECT TOP 10 Sub_Category,
       SUM(Sales) AS Total_Sales
FROM train
GROUP BY Sub_Category
ORDER BY Total_Sales DESC

-- 7. Sales by Ship Mode
SELECT Ship_Mode,
       SUM(Sales) AS Total_Sales
FROM train
GROUP BY Ship_Mode
ORDER BY Total_Sales DESC

-- 8. Sales by Year and Month
SELECT YEAR(Order_Date) AS Year,
       MONTH(Order_Date) AS Month,
       SUM(Sales) AS Total_Sales
FROM train
GROUP BY YEAR(Order_Date), MONTH(Order_Date)
ORDER BY Year ASC, Month ASC
