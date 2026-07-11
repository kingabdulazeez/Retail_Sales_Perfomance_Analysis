# Retail Sales Performance Analysis

## Project Overview

This project presents an end-to-end analysis of retail sales data to evaluate revenue performance, product trends, customer purchasing patterns, payment methods, returns, and regional performance.

The project uses Python, MySQL, Microsoft Excel, and Power BI to transform retail transaction data into actionable business insights.

## Business Problem

Retail businesses generate large volumes of transactional data. However, without effective analysis, it can be difficult to understand revenue trends, identify high-performing products, monitor product returns, and evaluate regional sales performance.

This project analyses retail sales data to identify key performance patterns and opportunities for improving business decision-making.

## Project Objectives

The analysis aims to:

* Analyse revenue trends over time.
* Identify top-performing products.
* Evaluate product return rates.
* Analyse customer payment methods.
* Examine delivery performance and product returns.
* Compare revenue performance across regions and product categories.
* Develop an interactive retail sales dashboard.
* Provide data-driven business recommendations.

## Dataset Overview

The dataset contains **80,000 retail transaction records and 17 variables**.

Key fields include:

* Order ID
* Customer ID
* Customer Name
* Customer Email
* Product Name
* Product Category
* Region
* State
* Quantity
* Unit Price
* Discount Rate
* Net Revenue
* Payment Method
* Order Date
* Delivery Days
* Return Status
* Salesperson ID

## Tools Used

* **Python:** Data cleaning, feature engineering, exploratory data analysis, and visualisation.
* **MySQL:** Retail data querying and advanced SQL analysis.
* **Microsoft Excel:** Pivot tables, calculations, KPI analysis, and charts.
* **Power BI:** Interactive dashboard development and business intelligence reporting.

## Data Cleaning and Preparation

The dataset was assessed for missing values, duplicate records, and incorrect data types.

The following preparation steps were performed:

* Reviewed 80,000 retail transaction records.
* Checked for missing values.
* Checked for duplicate records.
* Converted `order_date` to the appropriate date format.
* Extracted year, month, quarter, and day-of-week information.
* Created a `gross_revenue` variable.

### Calculated Variable

**Gross Revenue**

`Gross Revenue = Quantity × Unit Price`

Gross revenue was compared with net revenue to understand the effect of discounts and other sales adjustments.

## Exploratory Data Analysis

Python was used to explore retail sales performance.

The analysis included:

* Monthly revenue trends.
* Top 10 products by total revenue.
* Return rates by product category.
* Payment method distribution.
* Delivery days and return rate analysis.
* Average revenue by region and product category.

## SQL Analysis

MySQL was used to answer key retail business questions.

SQL concepts used include:

* `SELECT`
* `GROUP BY`
* Aggregate functions
* `CASE WHEN`
* Date functions
* Common Table Expressions (CTEs)
* Window functions
* `RANK()`

The SQL analysis examined:

* Revenue performance by product.
* Revenue by region and category.
* Monthly sales trends.
* Product return rates.
* Payment method distribution.
* Delivery performance.
* Top-performing products.
* Regional revenue rankings.
* Sales performance trends over time.

## Excel Analysis

Microsoft Excel was used for additional retail performance analysis.

The Excel analysis included:

* Revenue trend analysis.
* Product performance summaries.
* Regional sales analysis.
* Pivot tables and Pivot Charts.
* Revenue and order KPIs.
* Conditional formatting.
* Executive sales summaries.

## Power BI Dashboard

An interactive Power BI dashboard was developed to provide a consolidated overview of retail sales performance.

### Key Performance Indicators

The dashboard includes:

* Total Revenue
* Total Orders
* Average Order Value
* Total Quantity Sold
* Return Rate

### Dashboard Visuals

The dashboard contains:

* Revenue Trend
* Revenue by Product
* Revenue by Region
* Product Category Performance
* Payment Method Distribution
* Product Return Analysis

Interactive slicers allow users to analyse sales performance by:

* Year
* Region
* Product Category
* Payment Method

## Key Insights

1. Monthly revenue remained relatively stable across the primary analysis period, with moderate fluctuations in sales performance.

2. Smartphones generated the highest total revenue among the products analysed.

3. Electronics products represented several of the highest revenue-generating products.

4. Product return rates were relatively similar across categories, although Clothing recorded one of the highest return rates.

5. Payment methods were evenly distributed across customers, with no single payment channel dominating transactions.

6. Delivery days showed a weak relationship with product return rates.

## Business Recommendations

1. Prioritise high-performing products and ensure sufficient inventory availability.

2. Monitor product categories with higher return rates and investigate possible quality or customer expectation issues.

3. Continue supporting multiple payment methods to maintain customer payment flexibility.

4. Analyse discount strategies to understand their impact on gross and net revenue.

5. Use regional and category performance data to improve sales and marketing strategies.

6. Continue monitoring delivery performance and its relationship with customer returns.

## Repository Structure

```text
Retail_Sales_Performance_Analysis/
│
├── Retail_Store_Sales_Analysis.ipynb
├── retail_sales_queries.sql
├── retail_sales_project.xlsx
├── retail_sales_project.pbix
├── retail_sales_project.pdf
├── Retail_Sales_Performance_summary.pdf
└── README.md
```

## File Description

* **Retail_Store_Sales_Analysis.ipynb** – Python data cleaning, exploratory data analysis, feature engineering, and visualisations.
* **retail_sales_queries.sql** – MySQL queries used for sales, product, regional, and return analysis.
* **retail_sales_project.xlsx** – Excel analysis containing PivotTables, calculations, and charts.
* **retail_sales_project.pbix** – Interactive Power BI retail sales dashboard.
* **retail_sales_project.pdf** – Exported PDF version of the Power BI dashboard.
* **Retail_Sales_Performance_summary.pdf** – Final project summary containing findings and recommendations.
* **README.md** – Project documentation.

## Conclusion

This project demonstrates an end-to-end retail data analytics workflow using Python, MySQL, Excel, and Power BI. The analysis transforms retail transaction data into actionable insights that can support product strategy, revenue monitoring, customer experience, and business decision-making.

## Author

**Yusuf Bolaji Abdulazeez**

Data Analyst

**Skills:** Python | SQL | Excel | Power BI
