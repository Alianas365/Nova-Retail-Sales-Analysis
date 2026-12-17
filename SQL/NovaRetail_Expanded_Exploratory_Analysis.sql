/*
    Project : Nova Retail Sales Performance Analysis
    File    : Exploratory Data Analysis (EDA)
    Database: NovaRetail_Expanded
    Table   : dbo.NovaRetail_Expanded_Clean

    Purpose:
    Explore overall performance, product performance,
    regional performance, discounts, and monthly sales trends.

    Note:
    Sales, Total_Cost and Profit in this file are NET of returns
    (returned rows have a negative Quantity, so they reduce the totals).
    The Python notebook analyses sales and returns separately, so
    category / product figures there can differ slightly from here.
*/

Use NovaRetail_Expanded
Go

-- 1. Preview The Cleaned Dataset
Select *
From NovaRetail_Expanded_Clean

-- 2. Monthly Performance Analysis
Select Month(OrderDate) AS Months,
SUM(Total_Cost) As Total_Cost,
SUM(Sales) As Sales,
SUM(Profit) As Total_Profit,
Cast(
SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0) AS Decimal(10,2)) As Profit_Margin
From NovaRetail_Expanded_Clean
GrouP By Month(OrderDate)
Order By Month(OrderDate)

--3. Regional Performance
Select Region AS Region,
SUM(Total_Cost) As Total_Cost,
SUM(Sales) As Sales,
SUM(Profit) As Total_Profit,
Cast(
SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0) AS Decimal(10,2)) As Profit_Margin
From NovaRetail_Expanded_Clean
Group By Region
Order By Region

--4. Category Performance
Select Category,
SUM(Total_Cost) As Total_Cost,
SUM(Sales) As Sales,
SUM(Profit) As Total_Profit,
Cast(
Sum(Profit) * 100.00 / NullIf(Sum(Sales),0) As Decimal(10,2)) As Profit_Margin
From NovaRetail_Expanded_Clean
Group By Category
Order By Category

--5. Product Performance
Select Product,
SUM(Total_Cost) As Total_Cost,
SUM(Sales) As Sales,
SUM(Profit) As Total_Profit,
Cast(
Sum(Profit) * 100.00 / NullIf(Sum(Sales),0) As Decimal(10,2)) As Profit_Margin
From NovaRetail_Expanded_Clean
Group By Product
Order By Product

--6. SalesChannel Performance
Select SalesChannel,
SUM(Total_Cost) As Total_Cost,
SUM(Sales) As Sales,
SUM(Profit) As Total_Profit,
Cast(
Sum(Profit) * 100.00 / NullIf(Sum(Sales),0) As Decimal(10,2)) As Profit_Margin
From NovaRetail_Expanded_Clean
Group By SalesChannel
Order By SalesChannel

--7. Discount Performance (sales rows only, returns excluded)
-- Shows how the margin falls as the discount grows,
-- while the average units per row stay almost the same.
Select Cast(DiscountPct * 100 As Int) As Discount_Pct,
Count(*) As Order_Lines,
SUM(Sales) As Sales,
SUM(Profit) As Total_Profit,
Cast(
Sum(Profit) * 100.00 / NullIf(Sum(Sales),0) As Decimal(10,2)) As Profit_Margin,
Cast(Avg(Cast(Quantity As Float)) As Decimal(10,2)) As Avg_Units_Per_Line
From NovaRetail_Expanded_Clean
Where Quantity > 0
Group By Cast(DiscountPct * 100 As Int)
Order By Discount_Pct

--8. Quantity Returned
Select Category,
Sum(Quantity) * -1 As Returned_Units
From NovaRetail_Expanded_Clean
Where Quantity < 0
Group By Category
Order By Category
