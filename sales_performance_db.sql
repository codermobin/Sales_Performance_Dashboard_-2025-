CREATE DATABASE IF NOT EXISTS sales_performance_db;
USE sales_performance_db;

CREATE TABLE sales_orders (
    Order_ID INT PRIMARY KEY,
    Order_Date DATE,
    Region VARCHAR(20),
    Product VARCHAR(50),
    Category VARCHAR(30),
    Customer VARCHAR(50),
    Quantity INT,
    Unit_Price DECIMAL(10, 2),
    Sales DECIMAL(12, 2),
    Profit DECIMAL(12, 2)
);

USE sales_performance_db;

-- Query 1: Overall KPIs
SELECT 
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    ROUND((SUM(Profit) / SUM(Sales)) * 100, 2) AS Profit_Margin_Pct
FROM sales_orders;

-- Query 2: Sales & Profit by Region
SELECT Region, SUM(Sales) AS Total_Sales, SUM(Profit) AS Total_Profit
FROM sales_orders
GROUP BY Region
ORDER BY Total_Sales DESC;

-- Query 3: Sales & Profit by Category & Product
SELECT Category, Product, SUM(Quantity) AS Units_Sold, SUM(Sales) AS Total_Sales, SUM(Profit) AS Total_Profit
FROM sales_orders
GROUP BY Category, Product
ORDER BY Total_Sales DESC;

-- Query 4: Monthly Trend
SELECT DATE_FORMAT(Order_Date, '%Y-%m') AS Sales_Month, SUM(Sales) AS Monthly_Sales, SUM(Profit) AS Monthly_Profit
FROM sales_orders
GROUP BY Sales_Month
ORDER BY Sales_Month;