select * from superstore limit 10;
select count(*) as total_orders from superstore; --total orders  9800
SELECT COUNT(DISTINCT customer_id) AS total_customers FROM superstore;  --unique customers 793

--------------------------------------total sale---------------------------------------------------
select sum(sales) as total_sales
from superstore;

--------------------------------------Category wise sale -------------------------------------------
select category, sum(sales) as total_sales
from superstore
group by category
order by total_sales desc;


--------------------------------------sub category wise sale----------------------------------------
select sub_category ,sum(sales) as total_sales
from superstore
group by sub_category
order by total_sales desc;
--------------------------------------Regionwise sale----------------------------------------------

select region , sum(sales) as total_sales
from superstore
group by region
order by total_sales desc;

-------------------------------------Monthly sales-------------------------------------------------
select order_year, order_month,order_month_name, sum(sales) as monthly_sales
from superstore
group by order_year, order_month, order_month_name
order by order_year, order_month;

--------------------------------------yearly sales-------------------------------------------------
select order_year,  sum(sales) as yearly_sales
from superstore
group by order_year
order by order_year;


--------------------------------------sales by segment---------------------------------------------
select segment , sum(sales) as segment_sales
from superstore
group by segment
order by segment 



-------------------------------------Top 10 customers---------------------------------------------
select customer_name, sum(sales) as total_sales
from superstore
group by customer_name
order by total_sales desc
limit 10;


--------------------------------------Top 10 sates ------------------------------------------------

select state, sum(sales) as total_sales
from superstore
group by state
order by state asc
limit 10;

--------------------------------------Top 10 products by sale---------------------------------------
select
    product_name,
    sum(sales) as total_sales
from superstore
group by product_name
order by total_sales desc
limit 10;

--------------------------------------Products with Low Sales---------------------------------------



Select
    product_name,
    sum(sales) as  total_sales
from superstore
group by product_name
having sum(sales) < 200
order by total_sales;








	