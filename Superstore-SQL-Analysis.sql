SELECT TABLE_NAME 
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
select * from train
SELECT SUM(Sales) AS Total_Revenue
FROM train
 -- Sales by Region
SELECT Region, 
       SUM(Sales) AS Total_Sales
FROM train
GROUP BY Region
ORDER BY Total_Sales DESC
--Find the TOP 5 customers by total sales amount
SELECT TOP 5 Customer_Name,
       SUM(Sales) AS Total
FROM train
GROUP BY Customer_Name
ORDER BY Total DESC
--Find total sales by Category
select Category,
 sum(sales) as Total_sales
 from train 
 group by Category
 order by Total_sales DESC

 select Month(Order_date),
 sum(sales) as Total_sales
 from train 
 group by Month(Order_date)
 order by Total_sales DESC

 --Find total sales by Sub-Category, show only TOP 10
 select TOP 10 Sub_Category,
 sum(sales) as Total_sales
 from train
 group by Sub_Category
 order by Total_sales DESC
 --Find total sales by Ship Mode
 select Ship_Mode,
 sum(sales) as Total_sales
 from train
 group by Ship_Mode
 Order by Total_sales DESC

 --Find total sales by Year and Month together
 select YEAR(Order_Date), MONTH(Order_date),
 sum(sales) as Total_sales
 from train
 group by YEAR(Order_Date), MONTH(Order_date)
 order by Total_sales DESC