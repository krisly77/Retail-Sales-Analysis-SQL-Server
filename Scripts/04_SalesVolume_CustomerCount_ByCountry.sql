-- Which countries contribute the most to customer numbers and sales volume?

Select country, COUNT(distinct(s.customer_key)) as Customer_no, sum(s.sales_amount) as Sales_volume
From fact_sales s
Left Join dim_customers c
On s.customer_key = c.customer_key
Group by country
Order by COUNT(distinct(s.customer_key)) desc;