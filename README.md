# Sales Performance & Business Insights Analysis Using SQL

## Project Overview

This project explores sales performance data using SQL to uncover business insights relating to product performance, customer revenue contribution, geographical sales distribution and monthly revenue trends of a retail company

The objective is to demonstrate how SQL can be used not only to retrieve and manipulate data but also to answer business questions, identify performance patterns and generate actionable recommendations that support data-driven decision-making.

The analysis focuses on five key business areas:

1. Revenue contribution by product category.
2. Top revenue-generating products.
3. Customer revenue contribution.
4. Geographical sales distribution.
5. Monthly revenue trends.

## Business Objectives

The primary objectives of this project are to:

- Identify the product categories contributing the most to overall revenue.
- Determine the highest revenue-generating products.
- Identify high-value customers based on revenue contribution.
- Evaluate sales performance across different geographical markets.
- Analyse monthly revenue movements and identify periods of declining sales.
- Translate analytical findings into practical business recommendations.

## Tools and Technologies

| Tool | Purpose |
|---|---|
| SQL Server | Data querying and analysis |
| T-SQL | Data manipulation, aggregation and analytical calculations |
| GitHub | Project documentation and version control |
| PowerPoint | Business insights presentation and data storytelling |

## SQL Concepts and Techniques Applied

The project incorporates the following SQL concepts:

- **JOINs:** Combining fact and dimension tables to retrieve relevant business information.
- **Aggregate Functions:** Using `SUM()`, `COUNT()` and other aggregate functions to calculate business metrics.
- **GROUP BY:** Grouping sales data by product, customer, category, country and month.
- **ORDER BY:** Sorting analytical results.
- **Window Functions:** Applying `DENSE_RANK()`, `ROW_NUMBER()` and `LAG()` for ranking and comparative analysis.
- **Common Table Expressions (CTEs):** Structuring complex queries into logical and reusable sections.
- **CASE Statements:** Categorising and evaluating business data.
- **Data Quality Checks:** Identifying missing values, duplicate records and inconsistent data.
- **Date Functions:** Extracting monthly periods and analysing revenue trends.

## Business Questions and Analytical Findings

### 1. Revenue Contribution by Product Category

**Business Question:** Which product category generates the highest revenue?

**SQL Approach:** Joined `fact_sales` with `dim_products`, aggregated sales by product category and ranked the results.

**Finding:**

- Bikes generate the highest category revenue of **$28,316,272**.
- Accessories rank second with revenue of **$700,262**.
- Bikes generate approximately 97.5% more revenue than Accessories.

**Business Implication:**

Bikes are the dominant revenue-generating product category and play a significant role in the company's overall sales performance.

**Recommendation:**

Prioritise inventory availability and commercial strategies for the Bikes category. Evaluate product costs, gross margins and inventory turnover before making major investment decisions.

### 2. Top Five Revenue-Generating Products

**Business Question:** Which five products contribute the most to total sales?

**SQL Approach:** Aggregated sales by product and applied ranking functions to identify the highest revenue-generating products.

**Finding:**

| Rank | Product | Revenue |
|---|---|---:|
| 1 | Mountain-200 Black-46 | $1,373,454 |
| 2 | Mountain-200 Black-42 | $1,363,128 |
| 3 | Mountain-200 Silver-38 | $1,339,394 |
| 4 | Mountain-200 Silver-46 | $1,301,029 |
| 5 | Mountain-200 Black-38 | $1,294,854 |

**Business Implication:**

Mountain-200 products dominate the top five revenue-generating positions, indicating strong sales performance across this product range.

**Recommendation:**

Monitor stock availability and demand patterns across these products. Use historical sales performance to guide inventory allocation and reduce potential stockouts or excess inventory.

### 3. Customer Revenue Contribution

**Business Question:** Which customers generate the highest revenue?

**SQL Approach:** Joined customer and sales tables, aggregated revenue by customer and ranked the results to identify the highest revenue contributors.

**Finding:**

Jordan Turner is the highest revenue-generating customer, with a total revenue contribution of **$15,998**.

**Business Implication:**

Jordan Turner represents a high-value customer whose purchasing activity contributes to the company's sales. Customers with significant revenue contributions may offer opportunities for stronger customer relationships, repeat purchases and long-term revenue growth.

**Recommendation:**

Consider treating Jordan Turner as a key account through targeted retention initiatives, personalised offers and proactive relationship management. Monitor customer lifetime value, purchase frequency and profitability to assess the long-term value of the relationship.

### 4. Geographical Sales Distribution

**Business Question:** Which countries contribute the most to customer numbers and sales revenue?

**SQL Approach:** Grouped customer and sales data by country to calculate customer counts and total sales revenue across geographical markets.

**Finding:**

| Country | Number of Customers | Sales Revenue |
|---|---:|---:|
| United States | 7,482 | $9,162,327 |
| Australia | 3,591 | $9,060,172 |
| United Kingdom | 1,913 | $3,391,376 |
| France | 1,810 | $2,643,751 |
| Germany | 1,780 | $2,894,066 |
| Canada | 1,571 | $1,977,738 |

**Business Implication:**

The United States has the highest customer count and generates the highest sales revenue. However, Australia generates almost the same revenue despite having fewer than half the number of customers.

This suggests that average revenue per customer is considerably higher in Australia. Canada records the lowest customer count and sales revenue among the six countries.

**Recommendation:**

Prioritise customer acquisition and retention strategies in the United States while investigating the factors driving Australia's relatively high revenue per customer. Explore opportunities to improve customer spending and sales performance in lower-contributing markets, particularly Canada.

### 5. Monthly Revenue Trends

**Business Question:** How does monthly revenue change over time?

**SQL Approach:** Aggregated revenue by month and applied the `LAG()` window function to calculate month-over-month revenue changes.

**Finding:**

Monthly revenue declined in February, April, July and September, while the remaining months recorded growth compared with their preceding months.

**Business Implication:**

The fluctuations indicate variations in monthly sales performance. Periods of declining revenue may be associated with seasonal purchasing behaviour, promotional activities, inventory availability or other commercial factors.

**Recommendation:**

Investigate the factors contributing to revenue declines in February, April, July and September. Incorporate historical monthly performance into sales forecasting, promotional planning and inventory management.

## Overall Business Recommendations

Based on the analytical findings, the following actions are recommended:

1. **Strengthen product category management:** Prioritise the Bikes category while evaluating the growth potential and profitability of other product categories.
2. **Optimise product inventory:** Monitor demand and stock availability for the highest revenue-generating products.
3. **Improve customer retention:** Identify and retain high-value customers through targeted engagement and loyalty initiatives.
4. **Expand geographical market opportunities:** Investigate Australia's high average revenue per customer and identify opportunities to improve performance in lower-contributing markets.
5. **Improve revenue forecasting:** Use historical monthly revenue patterns to identify weaker sales periods and improve business planning.

## Data Quality Analysis

Data quality is an important component of reliable business analysis. The project incorporates checks to identify potential issues that could affect the accuracy of analytical results.

The following checks are considered:

| Data Quality Check | Purpose |
|---|---|
| Missing Values | Identify null or incomplete records in important columns. |
| Duplicate Records | Identify repeated transactions or records that may distort sales calculations. |
| Data Inconsistencies | Detect inconsistent values, formats and categorical entries. |
| Referential Integrity | Check whether foreign keys correctly reference corresponding dimension records. |
| Invalid Values | Identify negative quantities, invalid dates and other unexpected values. |

These checks help improve confidence in the results and reduce the risk of drawing misleading business conclusions.

## Key Analytical Takeaways

The analysis highlights several important observations:

- Bikes are the dominant revenue-generating product category.
- Mountain-200 products occupy all five positions among the highest revenue-generating products.
- Jordan Turner is the highest revenue-generating customer identified in the analysis.
- The United States leads in both customer numbers and sales revenue, while Australia generates comparable revenue with a significantly smaller customer base.
- February, April, July and September recorded month-over-month revenue declines.

These findings demonstrate how transactional sales data can be transformed into meaningful business intelligence to support product management, customer relationship management, geographical expansion and revenue planning.

## Project Limitations and Further Analysis

Although the analysis provides useful insights into sales performance, revenue alone does not provide a complete picture of business performance.

Further analysis could explore:

- Product profitability using cost and gross margin data.
- Customer segmentation using purchase frequency, recency and monetary value (RFM).
- Customer retention and churn patterns.
- Year-over-year revenue comparisons.
- Geographical performance using average revenue per customer.
- Product demand and inventory turnover.
- Customer concentration and revenue dependency.

These additional analyses would provide a more comprehensive understanding of the factors influencing business performance.

## Repository Structure

```text
Sales-Performance-SQL-Analysis/
│
├── SQL/
│   ├── 01_Data_Exploration.sql
│   ├── 02_Data_Quality_Analysis.sql
│   ├── 03_Revenue_By_Product_Category.sql
│   ├── 04_Top_Revenue_Generating_Products.sql
│   ├── 05_Customer_Revenue_Contribution.sql
│   ├── 06_Geographical_Sales_Distribution.sql
│   └── 07_Monthly_Revenue_Trends.sql
│
├── Presentation/
│   └── Sales_Performance_Business_Insights.pptx
│
├── Screenshots/
│   └── Query_Results/
│
└── README.md
```

## Conclusion

This project demonstrates the application of SQL in analysing sales performance and answering practical business questions.

By combining data exploration, data quality analysis, aggregation, ranking functions and time-based analysis, the project illustrates how SQL can be used to identify business opportunities and performance gaps.

Beyond technical query execution, the project emphasises the importance of interpreting analytical results and translating them into actionable recommendations that support informed business decisions.
