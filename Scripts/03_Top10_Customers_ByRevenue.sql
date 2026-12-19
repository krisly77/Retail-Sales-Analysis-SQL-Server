-- Find the top 10 Customers who have generated the highest revenue

SELECT * FROM
(SELECT first_name, last_name, SUM(s.sales_amount) AS Total_revenue,
ROW_NUMBER() OVER(ORDER BY SUM(s.sales_amount) DESC) AS Customer_rank
FROM fact_sales s LEFT JOIN dim_customers c ON s.customer_key = c.customer_key
GROUP BY first_name, last_name)t
WHERE Customer_rank <= 10;