-- How does monthly revenue change over time?
With Sales_Month_Table 
as
(
select datetrunc(month, order_date) as Sales_Month, sum(sales_amount) as Total_Revenue,
LAG(sum(sales_amount)) over (order by datetrunc(month, order_date)) as Prev_Total_Revenue
from fact_sales
where order_date is not null
group by datetrunc(month, order_date)
)
select Sales_Month, Total_Revenue, Prev_Total_Revenue, 
Total_Revenue - Prev_Total_Revenue as Monthy_Rev_Diff, 
 Case
        When Prev_Total_Revenue IS NULL Then 'No Previous Month'
        When Total_Revenue > Prev_Total_Revenue Then 'Growth'
        When Total_Revenue < Prev_Total_Revenue Then 'Decline'
        Else 'No Change'
    End As Monthly_Rev_Outcome
from Sales_Month_Table
where YEAR(Sales_Month) = 2013;