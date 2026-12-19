-- Which 5 Products generate the highest revenue (WINDOWS FUNCTIONS (ROW_NUMBER())

SELECT * 
FROM
	(SELECT product_name, SUM(s.sales_amount) AS Total_revenue, 
	ROW_NUMBER() OVER (ORDER BY SUM(s.sales_amount) DESC) AS Rank_Products
	FROM fact_sales s 
	LEFT JOIN dim_products p 
	ON s.product_key = p.product_key
	GROUP BY product_name) t
WHERE Rank_Products <= 5;
