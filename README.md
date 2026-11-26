# Nova Retail Sales Performance Analysis

## Project Overview
This project analyzes a sample retail sales dataset for Nova Retail covering January to March 2026. The objective is to assess sales and profitability, validate data quality, and identify performance patterns across products, regions, and months.

> **Dataset note:** Nova Retail is a fictional training case. The dataset contains 20 sample transactions, and all monetary values are in EGP.

## Tools Used
- **Microsoft Excel:** Data preparation, PivotTables, interactive dashboard, and slicers.
- **SQL Server (T-SQL):** Data cleaning checks, data validation, and exploratory data analysis.

## Dataset
The dataset includes:
- OrderID and OrderDate
- Region, Category, and Product
- Quantity, UnitPrice, and UnitCost
- Calculated fields: Revenue, Total_Cost, and Profit

## Data Cleaning & Validation
The SQL cleaning script includes checks for:
- Duplicate records and duplicate OrderIDs
- NULL and blank values
- Whitespace in text fields
- Date range and year consistency
- Non-positive quantities, unit prices, and unit costs
- Consistency of calculated Revenue, Total_Cost, and Profit
- Unusual numeric ranges and basic business logic, including unit cost compared with unit price

The working table was kept separate from the original imported table.

## Exploratory Data Analysis
The SQL analysis covers:
- Overall revenue, profit, order count, units sold, and profit margin
- Performance by product
- Performance by region
- Monthly revenue, profit, quantity, and profit margin

## Key Results

| KPI | Result |
|---|---:|
| Total Revenue | EGP 302,200 |
| Total Profit | EGP 72,535 |
| Total Orders | 20 |
| Overall Profit Margin | 24.0% |

### Monthly Performance

| Month (2026) | Revenue (EGP) | Profit (EGP) | Units Sold |
|---|---:|---:|---:|
| January | 111,150 | 26,290 | 102 |
| February | 93,350 | 25,920 | 112 |
| March | 97,700 | 20,325 | 38 |

### Initial Insights
- January recorded the highest revenue and total profit.
- February had the highest unit volume, while revenue was lower than January.
- March revenue increased compared with February, but total profit and unit volume decreased.
- The overall profit margin across the period was approximately 24.0%.

## Repository Structure

```text
Nova-Retail-Sales-Analysis/
├── README.md
├── NovaRetail_Data_Cleaning.sql
├── NovaRetail_Exploratory_Analysis.sql
└── Nova_Retail_Sales_Dashboard.xlsm
```

## Project Files
- `NovaRetail_Data_Cleaning.sql` — SQL data-quality checks and validation.
- `NovaRetail_Exploratory_Analysis.sql` — SQL queries for overall, product, regional, and monthly analysis.
- `Nova_Retail_Sales_Dashboard.xlsm` — Excel dashboard workbook.

## Notes
This is a portfolio learning project using a small sample dataset. Findings describe this dataset only and should not be interpreted as actual business results.
