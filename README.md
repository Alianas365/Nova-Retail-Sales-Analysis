# Nova Retail Sales Performance Analysis
![Nova Retail Dashboard](dashboard.png)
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
- Performance by category, and profit margin by product and region
- Product ranking, revenue share, and month-over-month change using window functions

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

### Key Insights
- **Laptops drive revenue but earn a low margin:** 41.4% of revenue and 27.6% of profit, at a 16.0% margin.
- **March was the weakest month for margin:** 20.8%, compared with 27.8% in February. Laptops and monitors made up about 84% of March revenue.
- **Office Supplies has the highest margin but little revenue:** 56.9% margin on 2.4% of revenue.
- **Electronics is the largest category:** 74.0% of revenue, with a 20.8% margin.
- **Mansoura leads on revenue** (EGP 112,900), while Alexandria has the highest margin (25.6%).

### Recommendations to Test
- Offer accessories (mouse, keyboard) alongside laptops to see whether this lifts the margin per order.
- Track the product mix each month, not only total revenue, because it affects profit.
- Collect more data before acting: 20 transactions are too few to confirm a trend (March has only 4).

## How to Run
1. Open SQL Server Management Studio.
2. Run `NovaRetail_Setup.sql` to create the database and load the data.
3. Run `NovaRetail_Data_Cleaning.sql`.
4. Run `NovaRetail_Exploratory_Analysis.sql`.
5. Open `Nova_Retail_Sales_Dashboard.xlsm` in Excel to explore the dashboard.

## Repository Structure

```text
Nova-Retail-Sales-Analysis/
├── README.md
├── dashboard.png
├── NovaRetail_Sales.csv
├── NovaRetail_Setup.sql
├── NovaRetail_Data_Cleaning.sql
├── NovaRetail_Exploratory_Analysis.sql
└── Nova_Retail_Sales_Dashboard.xlsm
```

## Project Files
- `NovaRetail_Sales.csv` — The 20 sample transactions.
- `NovaRetail_Setup.sql` — Creates the database and tables and loads the data.
- `NovaRetail_Data_Cleaning.sql` — SQL data-quality checks and validation.
- `NovaRetail_Exploratory_Analysis.sql` — SQL queries for overall, product, regional, and monthly analysis.
- `Nova_Retail_Sales_Dashboard.xlsm` — Excel dashboard workbook.

## Notes
This is a portfolio learning project using a small sample dataset. Findings describe this dataset only and should not be interpreted as actual business results.
