-- Which 5 Product category generate the highest revenue

SELECT TOP 5 category, SUM(s.sales_amount) AS Total_revenue
FROM fact_sales s 
LEFT JOIN dim_products p 
ON s.product_key = p.product_key
GROUP BY category
ORDER BY Total_revenue DESC;