# Python Analysis – Nova Retail

## Project Overview
This notebook analyzes Nova Retail's 2025 sales data using Python to identify profit drivers, evaluate discount performance, understand customer returns, and provide actionable business recommendations.

## Tools & Libraries
- Python
- Pandas – data cleaning, transformation, and analysis
- Matplotlib – data visualization

## Workflow
1. Loaded and inspected the raw dataset.
2. Identified and handled duplicate records and missing values.
3. Standardized category and product names.
4. Converted order dates into datetime format.
5. Calculated Sales, Total Cost, and Profit.
6. Separated sales transactions from return transactions for analysis.
7. Performed exploratory data analysis across multiple business dimensions.
8. Created charts and exported the cleaned dataset.

## Business Analysis
The notebook investigates:

- **Monthly Performance:** Sales, profit, profit margin, order volume, and average order value.
- **Category Performance:** Sales contribution, profit contribution, and margins.
- **Product Performance:** Top products by profit and their profitability.
- **Discount Analysis:** How discount levels affect profit margins and quantities sold.
- **Regional & Customer Analysis:** Performance by region, sales channel, customer segment, and payment method.
- **Returns Analysis:** Return rates by product category and customer segment.

## Key Findings
- Sales increased from EGP 2.99M in January to EGP 6.13M in December.
- Fashion generated 41.9% profit margin, compared with 25.0% for Electronics.
- Higher discounts were associated with lower profit margins, without a meaningful increase in average units per order line.
- Laptop profit margin fell to 8.0% at a 20% discount.
- Returns represented approximately 1.16% of sales value.
- Five products contributed 59% of total profit.

## Business Recommendations
- Test a maximum discount limit of 10% before applying it broadly.
- Review discount policies for high-value products, especially laptops.
- Explore opportunities to promote high-margin products.
- Prepare inventory and staffing for stronger year-end demand.
- Monitor return patterns across categories and customer segments.

## How to Run
1. Install the required libraries:
   `pip install pandas matplotlib`
2. 2. Keep the repository folder structure unchanged. The raw CSV should be in the root-level `Data` folder; the notebook reads it from `../Data/Nova_Retail_Expanded_Raw_Dataset_v2.csv`..
3. Run the notebook cells from top to bottom.

The notebook exports the cleaned dataset as `clean_sales.csv` and saves visualizations in an `images` folder.

## Limitations
- The analysis covers one year of data only.
- Returns cannot always be linked to their original sales transactions.
- Discount analysis identifies patterns, not proven causal effects.
- No customer ID is available to analyze repeat purchasing behavior.
