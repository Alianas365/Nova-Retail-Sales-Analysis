/*
    Project: Nova Retail Sales Performance Analysis
    File: Exploratory Data Analysis (EDA)
    Database: NovaRetailDB
    Table: dbo.NovaRetail_copy

    Purpose:
    Explore overall performance, product performance,
    regional performance, and monthly sales trends.

    Note:
    This script is read-only. It does not modify or delete data.
*/

-- 1. Preview the cleaned dataset
SELECT *
FROM dbo.NovaRetail_copy;


-- 2. Overall business performance
SELECT
    SUM(Revenue) AS Total_Revenue,
    SUM(Profit) AS Total_Profit,
    COUNT(OrderID) AS Total_Orders,
    SUM(Quantity) AS Total_Units_Sold,
    CAST(
        SUM(Profit) * 100.0 / NULLIF(SUM(Revenue), 0)
        AS DECIMAL(10, 2)
    ) AS Overall_Profit_Margin_Percentage
FROM dbo.NovaRetail_copy;


-- 3. Product performance
SELECT
    Product,
    SUM(Revenue) AS Total_Revenue,
    SUM(Profit) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity
FROM dbo.NovaRetail_copy
GROUP BY Product
ORDER BY Total_Revenue DESC;


-- 4. Regional performance
SELECT
    Region,
    SUM(Revenue) AS Total_Revenue,
    SUM(Profit) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity
FROM dbo.NovaRetail_copy
GROUP BY Region
ORDER BY Total_Revenue DESC;


-- 5. Monthly sales and profit trend
SELECT
    YEAR(OrderDate) AS Sales_Year,
    MONTH(OrderDate) AS Sales_Month,
    SUM(Revenue) AS Total_Revenue,
    SUM(Profit) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity,
    CAST(
        SUM(Profit) * 100.0 / NULLIF(SUM(Revenue), 0)
        AS DECIMAL(10, 2)
    ) AS Profit_Margin_Percentage
FROM dbo.NovaRetail_copy
GROUP BY
    YEAR(OrderDate),
    MONTH(OrderDate)
ORDER BY
    Sales_Year,
    Sales_Month;
