/*
    Project: Nova Retail Sales Performance Analysis
    Script : Data Cleaning & Validation
    Table  : dbo.NovaRetail_copy

    Purpose:
      - Inspect data quality before making changes.
      - Standardize text values by trimming surrounding spaces.
      - Validate duplicates, missing values, dates, numeric values,
        and calculated columns.

    IMPORTANT:
      This script does NOT delete rows. It has one UPDATE (step 6) that
      trims surrounding spaces in text columns of the working copy.
      Review any returned records before deciding whether they should be changed.
*/

USE NovaRetailDB;
GO

/*==============================================================
  1. Inspect the working table
==============================================================*/
SELECT *
FROM dbo.NovaRetail_copy;
GO

/*==============================================================
  2. Check for exact duplicate rows
  Expected result: no rows (row_num > 1)
==============================================================*/
WITH duplicate_cte AS
(
    SELECT *,
           ROW_NUMBER() OVER
           (
               PARTITION BY OrderID, OrderDate, Region, Category, Product,
                            Quantity, UnitPrice, UnitCost, Revenue,
                            Total_Cost, Profit
               ORDER BY OrderID
           ) AS row_num
    FROM dbo.NovaRetail_copy
)
SELECT *
FROM duplicate_cte
WHERE row_num > 1;
GO

/*==============================================================
  3. Check duplicate OrderIDs
  Review these results; repeated IDs are not always duplicates
  if an order can contain multiple product lines.
==============================================================*/
SELECT OrderID, COUNT(*) AS Occurrences
FROM dbo.NovaRetail_copy
GROUP BY OrderID
HAVING COUNT(*) > 1;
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
    SUM(CASE WHEN Revenue IS NULL THEN 1 ELSE 0 END) AS Revenue_Nulls,
    SUM(CASE WHEN Total_Cost IS NULL THEN 1 ELSE 0 END) AS Total_Cost_Nulls,
    SUM(CASE WHEN Profit IS NULL THEN 1 ELSE 0 END) AS Profit_Nulls
FROM dbo.NovaRetail_copy;
GO

/*==============================================================
  5. Check blank or whitespace-only text values
  Expected result: no rows
==============================================================*/
SELECT *
FROM dbo.NovaRetail_copy
WHERE NULLIF(LTRIM(RTRIM(Region)), '') IS NULL
   OR NULLIF(LTRIM(RTRIM(Category)), '') IS NULL
   OR NULLIF(LTRIM(RTRIM(Product)), '') IS NULL;
GO

/*==============================================================
  6. Preview text values after trimming spaces
==============================================================*/
SELECT
    Region,
    LTRIM(RTRIM(Region)) AS Clean_Region
FROM dbo.NovaRetail_copy;
GO

/* Apply trimming to text columns.
   This is safe to rerun; already-trimmed values remain unchanged. */
UPDATE dbo.NovaRetail_copy
SET Region   = LTRIM(RTRIM(Region)),
    Category = LTRIM(RTRIM(Category)),
    Product  = LTRIM(RTRIM(Product));
GO

/*==============================================================
  7. Check distinct values in categorical columns
==============================================================*/
SELECT DISTINCT Region
FROM dbo.NovaRetail_copy
ORDER BY Region;

SELECT DISTINCT Category
FROM dbo.NovaRetail_copy
ORDER BY Category;

SELECT DISTINCT Product
FROM dbo.NovaRetail_copy
ORDER BY Product;
GO

/*==============================================================
  8. Check date range and available years
==============================================================*/
SELECT
    MIN(OrderDate) AS First_Order_Date,
    MAX(OrderDate) AS Last_Order_Date
FROM dbo.NovaRetail_copy;

SELECT DISTINCT YEAR(OrderDate) AS Order_Year
FROM dbo.NovaRetail_copy
ORDER BY Order_Year;
GO

/*==============================================================
  9. Check invalid or unexpected numeric values
  Expected result: no rows for this dataset
==============================================================*/
SELECT *
FROM dbo.NovaRetail_copy
WHERE Quantity <= 0
   OR UnitPrice <= 0
   OR UnitCost <= 0;
GO

/*==============================================================
  10. Validate calculated columns
  BIGINT prevents SMALLINT arithmetic overflow during multiplication.
  Expected result for each query: no rows
==============================================================*/
-- Revenue should equal Quantity * UnitPrice
SELECT *
FROM dbo.NovaRetail_copy
WHERE Revenue <> CAST(Quantity AS BIGINT) * UnitPrice;
GO

-- Total_Cost should equal Quantity * UnitCost
SELECT *
FROM dbo.NovaRetail_copy
WHERE Total_Cost <> CAST(Quantity AS BIGINT) * UnitCost;
GO

-- Profit should equal Revenue - Total_Cost
SELECT *
FROM dbo.NovaRetail_copy
WHERE Profit <> Revenue - Total_Cost;
GO

/*==============================================================
  11. Review numeric ranges for potential outliers
==============================================================*/
SELECT
    MIN(Quantity) AS Min_Quantity,
    MAX(Quantity) AS Max_Quantity,
    MIN(UnitPrice) AS Min_UnitPrice,
    MAX(UnitPrice) AS Max_UnitPrice,
    MIN(UnitCost) AS Min_UnitCost,
    MAX(UnitCost) AS Max_UnitCost
FROM dbo.NovaRetail_copy;
GO

/*==============================================================
  12. Business-rule check: cost should be lower than selling price
  Expected result for this dataset: no rows
==============================================================*/
SELECT *
FROM dbo.NovaRetail_copy
WHERE UnitCost >= UnitPrice;
GO

/*==============================================================
  END OF DATA CLEANING & VALIDATION
==============================================================*/
