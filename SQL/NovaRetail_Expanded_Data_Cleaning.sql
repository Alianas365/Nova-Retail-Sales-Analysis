/*
   Project : Nova_Retail_Expanded
   Script  : Data Cleaning & Validation
   Table   : NovaRetail_Expanded_Clean


   Purpose:
      - Inspect data quality before making changes.
      - Standardize text values (trim spaces, fix inconsistent names,
        fill missing Region).
      - Remove duplicate rows.
      - Validate missing values, dates, numeric values,
        and calculated columns.
*/

Use NovaRetail_Expanded
Go

/*==============================================================
  1. Inspect the working table
==============================================================*/
Select *
From NovaRetail_Expanded_Clean
Go

/*==============================================================
  2. Standardize text values
  Done BEFORE removing duplicates, so rows that differ only by
  extra spaces or capital letters are treated as the same row.
==============================================================*/
-- Remove leading / trailing spaces from all text columns
Update NovaRetail_Expanded_Clean
Set Region          = Trim(Region),
    Category        = Trim(Category),
    Product         = Trim(Product),
    PaymentMethod   = Trim(PaymentMethod),
    SalesChannel    = Trim(SalesChannel),
    CustomerSegment = Trim(CustomerSegment)
Go

-- Fix inconsistent capital letters in Category
-- (e.g. 'home appliances' -> 'Home Appliances')
Update NovaRetail_Expanded_Clean
Set Category = Case Lower(Category)
                   When 'electronics'     Then 'Electronics'
                   When 'furniture'       Then 'Furniture'
                   When 'home appliances' Then 'Home Appliances'
                   When 'sports'          Then 'Sports'
                   When 'fashion'         Then 'Fashion'
                   Else Category
               End
Go

-- Keep rows with a missing Region instead of deleting their sales
Update NovaRetail_Expanded_Clean
Set Region = 'Unknown'
Where Region Is Null Or Region = ''
Go

/*==============================================================
  3. Checking & Cleaning Duplicate Rows
==============================================================*/
With duplicate_cte As
(
    SELECT *,
           ROW_NUMBER() OVER
           (
               PARTITION BY OrderID, OrderDate, Region, Category, Product,
                            Quantity, UnitPrice, UnitCost, DiscountPct,
                            PaymentMethod, SalesChannel, CustomerSegment
               ORDER BY OrderID
           ) AS row_num
    FROM NovaRetail_Expanded_Clean
)
Delete FROM duplicate_cte
WHERE row_num > 1;
GO

/*==============================================================
  4. Check NULL values in all columns
  Expected result: all counts = 0
==============================================================*/
SELECT
    SUM(CASE WHEN OrderID IS NULL THEN 1 ELSE 0 END) AS OrderID_Nulls,
    SUM(CASE WHEN OrderDate IS NULL THEN 1 ELSE 0 END) AS OrderDate_Nulls,
    SUM(CASE WHEN Region IS NULL THEN 1 ELSE 0 END) AS Region_Nulls,
    SUM(CASE WHEN Category IS NULL THEN 1 ELSE 0 END) AS Category_Nulls,
    SUM(CASE WHEN Product IS NULL THEN 1 ELSE 0 END) AS Product_Nulls,
    SUM(CASE WHEN Quantity IS NULL THEN 1 ELSE 0 END) AS Quantity_Nulls,
    SUM(CASE WHEN UnitPrice IS NULL THEN 1 ELSE 0 END) AS UnitPrice_Nulls,
    SUM(CASE WHEN UnitCost IS NULL THEN 1 ELSE 0 END) AS UnitCost_Nulls,
    SUM(CASE WHEN DiscountPct IS NULL THEN 1 ELSE 0 END) AS DiscountPct_Nulls,
    SUM(CASE WHEN SalesChannel IS NULL THEN 1 ELSE 0 END) AS SalesChannel_Nulls,
    SUM(CASE WHEN PaymentMethod IS NULL THEN 1 ELSE 0 END) AS PaymentMethod_Nulls,
    SUM(CASE WHEN CustomerSegment IS NULL THEN 1 ELSE 0 END) AS CustomerSegment_Nulls
from NovaRetail_Expanded_Clean
Go

/*==============================================================
  5. Check blank or whitespace-only text values
  Expected result: no rows
==============================================================*/
Select *
From NovaRetail_Expanded_Clean
Where
Trim(Region) = ''
Or Trim(Category) = ''
Or Trim(Product) = ''
Or Trim(SalesChannel) = ''
Or Trim(CustomerSegment) = ''
Or Trim(PaymentMethod) = ''
Go

/*==============================================================
  6. Checking Quantity & UnitPrice & UnitCost Values
  Negative quantities are treated as returns.
==============================================================*/
SELECT
    MIN(Quantity) AS Min_Quantity,
    MAX(Quantity) AS Max_Quantity,
    COUNT(CASE WHEN Quantity = 0 THEN 1 END) AS Zero_Quantity,
    COUNT(CASE WHEN Quantity < 0 THEN 1 END) AS Returned_Rows
FROM NovaRetail_Expanded_Clean;

SELECT
    MIN(UnitCost) AS Min_UnitCost,
    MAX(UnitCost) AS Max_UnitCost,
    COUNT(CASE WHEN UnitCost <= 0 THEN 1 END) AS Zero_UnitCost
FROM NovaRetail_Expanded_Clean;

SELECT
    MIN(UnitPrice) AS Min_UnitPrice,
    MAX(UnitPrice) AS Max_UnitPrice,
    COUNT(CASE WHEN UnitPrice <= 0 THEN 1 END) AS Zero_UnitPrice
FROM NovaRetail_Expanded_Clean;
Go

/*==============================================================
  7. Checking DiscountPct Values
==============================================================*/
Select
MIn(DiscountPct) As Min_Discount,
Max (DiscountPct) As Max_Discount,
COUNT(Case When DiscountPct < 0
Or DiscountPct >0.20 THEN 1 END) AS Invalid_Discount
From NovaRetail_Expanded_Clean
Go

/*==============================================================
  8. Checking Date Range
==============================================================*/
Select
MIN(OrderDate) As Earliest_Date,
MAX(OrderDate) As Latest_Date,
Count(Case When OrderDate >= '20260101' or OrderDate < '20250101' Then 1 END) As Out_Of_Range
From NovaRetail_Expanded_Clean
Go

/*==============================================================
  9. Check distinct values in categorical columns
==============================================================*/
Select Distinct Category
From NovaRetail_Expanded_Clean
Order BY Category

Select Distinct Region
From NovaRetail_Expanded_Clean
Order BY Region

Select Distinct Product
From NovaRetail_Expanded_Clean
Order BY Product
Go

/*==============================================================
  10. Creating Extra Columns
==============================================================*/
Alter Table NovaRetail_Expanded_Clean
ADD Sales Decimal(18,2)
Go

Update NovaRetail_Expanded_Clean
Set Sales = UnitPrice * Quantity * (1 - DiscountPct)
Go

Alter Table NovaRetail_Expanded_Clean
ADD Total_Cost Decimal(18,2)
Go

Update NovaRetail_Expanded_Clean
Set Total_Cost = UnitCost * Quantity
Go

Alter Table NovaRetail_Expanded_Clean
ADD Profit Decimal(18,2)
Go

Update NovaRetail_Expanded_Clean
Set Profit = Sales - Total_Cost
Go

Select Sales,Total_Cost,Profit
From NovaRetail_Expanded_Clean
Go

/*==============================================================
  11. Final Validation
==============================================================*/
Select
Count(*)  As Total_Rows,
Count(Distinct OrderId) As Total_Orders,
Sum (Sales) As Total_Sales,
Sum (Total_Cost) As Total_Cost,
Sum(Profit) As Total_Profit,
Sum(Quantity) As Net_Quantity,
Count(Case When Quantity < 0 Then 1 End) As Return_Rows
From NovaRetail_Expanded_Clean
Go

/*==============================================================
  END OF DATA CLEANING & VALIDATION
==============================================================*/
