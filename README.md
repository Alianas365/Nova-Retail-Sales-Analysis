# Nova Retail | Sales Performance Analysis

## Project Overview

This project analyzes Nova Retail's sales data to evaluate business performance, profitability, product performance, and return activity.

The project follows an end-to-end data analysis workflow using **Excel, SQL Server, Python, and Power BI**, with consistent data and validated results across tools.

The dataset covers the period from **January 1, 2025, to December 31, 2025**.

> **Dataset Note:** Nova Retail is a fictional business case created for portfolio and analytical practice. All monetary values are in EGP.

## Business Objectives

- Evaluate overall sales and profitability.
- Identify high-performing and low-performing products and categories.
- Compare performance across regions and sales channels.
- Analyze monthly sales and profit trends.
- Understand product returns and their impact on performance.
- Present actionable business insights and recommendations.

## Tools & Technologies

- **Microsoft Excel:** Data cleaning, PivotTables, KPI analysis, and interactive dashboard.
- **SQL Server (T-SQL):** Data cleaning, validation, and exploratory data analysis.
- **Python:** Data preparation, analysis, and visualization using Pandas and Matplotlib.
- **Power BI:** Interactive dashboard, DAX measures, KPI tracking, and business reporting.

## Dataset Overview

The original dataset contains **5,010 records** and 12 columns, including:

- OrderID and OrderDate
- Region, Category, and Product
- Quantity, UnitPrice, and UnitCost
- DiscountPct
- PaymentMethod
- SalesChannel
- CustomerSegment

After data cleaning:
- 10 duplicate records were removed.
- 18 missing Region values were standardized as `Unknown`.
- Text fields were standardized.
- Data types and numerical ranges were validated.
- Negative quantities were retained because they represent product returns.

The cleaned dataset contains **5,000 records** and **3,000 distinct orders**.

## Data Preparation & Calculations

The following calculated fields were used:

- **Sales:** UnitPrice × Quantity × (1 − DiscountPct)
- **Total Cost:** UnitCost × Quantity
- **Profit:** Sales − Total Cost
- **Profit Margin:** Total Profit ÷ Total Sales

Negative values resulting from returns were preserved to reflect their impact on net performance.

## Key Performance Indicators

| KPI | Result |
|---|---:|
| Total Sales | EGP 52,688,960.20 |
| Total Cost | EGP 38,800,358.32 |
| Total Profit | EGP 13,888,601.88 |
| Profit Margin | 26.36% |
| Total Orders | 3,000 |
| Net Quantity | 10,319 |
| Returned Units | 125 |
| Return Transactions | 59 |

*Profit represents product-level gross profit before operating expenses.*

## Analysis Performed

### Excel
- Data cleaning and validation.
- Monthly performance analysis.
- Category, regional, and product analysis.
- Sales channel analysis.
- Returns analysis.
- KPI summary and interactive dashboard.

### SQL
- Data quality checks and duplicate removal.
- Handling missing and inconsistent values.
- Calculated sales, cost, and profit fields.
- Monthly performance analysis.
- Regional and category performance.
- Product and sales channel analysis.
- Discount and returns analysis.

### Python
- Data inspection and preparation using Pandas.
- Data quality validation.
- Exploratory Data Analysis.
- Business-focused aggregations and visualizations.

### Power BI
- Interactive sales performance dashboard.
- KPI cards and DAX measures.
- Monthly sales and profit trends.
- Category, region, and sales channel comparisons.
- Top 5 products by sales.
- Interactive filters for date, region, and category.

## Business Insights & Recommendations

The analysis focuses on understanding not only how much the business sells, but also how sales translate into profit.

Key areas for business decisions include:

- Monitoring product profitability instead of relying on revenue alone.
- Reviewing regional and channel performance to identify growth opportunities.
- Investigating the relationship between discounts and profitability.
- Monitoring product returns to identify potential quality or customer satisfaction issues.
- Tracking monthly performance to identify changes in sales and profit.

Recommendations should be evaluated against additional business data before implementation.

## Repository Structure

```text
Nova-Retail-Sales-Analysis/
│
├── Excel/
│   ├── Nova_Retail_Expanded.xlsx
│   └── README.md
│
├── SQL/
│   ├── NovaRetail_Expanded_Data_Cleaning.sql
│   ├── NovaRetail_Expanded_Exploratory_Analysis.sql
│   └── README.md
│
├── Python/
│   ├── Nova_Retail_Expanded_Analysis.ipynb
│   └── README.md
│
├── PowerBI/
│   ├── Nova_Retail_Expanded.pbix
│   └── README.md
│
└── README.md
```

## Project Purpose

This project demonstrates practical data analysis skills across multiple tools, including data cleaning, validation, exploratory analysis, visualization, and business insight generation.

The objective is to demonstrate an end-to-end analytical workflow suitable for real-world business reporting and decision support.
