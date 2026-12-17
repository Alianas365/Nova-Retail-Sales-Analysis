# SQL Analysis – Nova Retail

## Project Overview
This folder contains SQL Server scripts used to clean, validate, and analyze Nova Retail's 2025 sales dataset.

## Tools
- Microsoft SQL Server
- T-SQL

## Scripts

### 1. Data Cleaning
`NovaRetail_Expanded_Data_Cleaning.sql`

This script covers:
- Inspecting the source table.
- Standardizing text fields.
- Handling missing Region values.
- Identifying and removing duplicate records.
- Validating data quality and numerical ranges.
- Creating Sales, Total_Cost, and Profit columns.
- Performing final validation checks.

### 2. Exploratory Data Analysis
`NovaRetail_Expanded_Exploratory_Analysis.sql`

This script explores:
- Monthly sales and profit performance.
- Regional performance.
- Category profitability.
- Product performance.
- Sales channel analysis.
- Returns analysis.
- Discount performance.

## Key Business Metrics

| Metric | Result |
|---|---:|
| Net Sales | EGP 52,688,960.20 |
| Net Profit | EGP 13,888,601.88 |
| Profit Margin | 26.36% |
| Total Orders | 3,000 |
| Returned Units | 125 |

## Data Quality Results
- 10 duplicate records removed.
- 18 missing Region values standardized as `Unknown`.
- Negative Quantity values retained to represent returns.
- Final cleaned dataset: 5,000 records.

## How to Run
1. Import the original dataset into SQL Server.
2. Create the working table `NovaRetail_Expanded_Clean`.
3. Run the data cleaning script.
4. Review the validation results.
5. Run the exploratory analysis script.

## Business Value
The SQL analysis transforms raw transaction data into structured business insights, helping identify performance trends, profitability drivers, and areas requiring further investigation.

## Notes
- Dataset period: January–December 2025.
- The dataset is fictional and intended for portfolio purposes.
- Profit represents product-level gross profit before operating expenses.
