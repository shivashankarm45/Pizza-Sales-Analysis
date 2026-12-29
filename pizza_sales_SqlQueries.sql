use Pizza_Sales_Database;
select * from pizza_sales;

-- Total Revenue

select SUM(pizza_sales.total_price)  as Total_Revenue
from pizza_sales;

-- Average Order Value

select SUM(pizza_sales.total_price) / COUNT(Distinct pizza_sales.order_id) as Average_Order_value
from pizza_sales; 

-- Total Pizzas Sold

select sum(pizza_sales.quantity) as Total_Pizza_Sold
from pizza_sales; 

-- Total Orders Placed

select COUNT(Distinct pizza_sales.order_id) as Total_orders
from pizza_sales;

-- Avg pizzzas per order

select cast(sum(pizza_sales.quantity)  / cast(COUNT(distinct pizza_sales.order_id) as float) as decimal(10,2)) as Avg_pizzzas_per_order
from pizza_sales;

-- Daily Trends
select DATENAME(WEEKDAY,pizza_sales.order_date) as order_day,COUNT(distinct pizza_sales.order_id) as TotalOrder
from pizza_sales
group by DATENAME(WEEKDAY,pizza_sales.order_date)

-- Monthly Trends

select DATENAME(MONTH,pizza_sales.order_date) as order_day,COUNT(distinct pizza_sales.order_id) as TotalOrder
from pizza_sales
group by DATENAME(MONTH,pizza_sales.order_date)
order by COUNT(distinct pizza_sales.order_id) desc

-- percentage of sales by pizza category

select pizza_sales.pizza_category ,sum(pizza_sales.total_price) as total_sales 
,cast(sum(pizza_sales.total_price) * 100 / (select sum(pizza_sales.total_price) from pizza_sales) as decimal(10,2)) as PCT
from pizza_sales
group by pizza_sales.pizza_category

-- by month
select pizza_sales.pizza_category ,sum(pizza_sales.total_price) as total_sales 
,cast(sum(pizza_sales.total_price) * 100 / (select sum(pizza_sales.total_price) from pizza_sales where DATEPART(MONTH,order_date)=1) as decimal(10,2)) as PCT
from pizza_sales
where DATEPART(MONTH,order_date)=1
group by pizza_sales.pizza_category

 
-- by hour
Select datepart(HOUR,pizza_sales.order_time) as Hours,COUNT(Distinct pizza_sales.order_id) as TotalOrders
from pizza_sales
group by datepart(HOUR,pizza_sales.order_time) 
order by  datepart(HOUR,pizza_sales.order_time)


-- percentage of sales by pizza size

select pizza_sales.pizza_size ,sum(pizza_sales.total_price) as total_sales 
,cast(sum(pizza_sales.total_price) * 100 / (select sum(pizza_sales.total_price) from pizza_sales) as decimal(10,2)) as PCT
from pizza_sales
group by pizza_sales.pizza_size
order by PCT desc;

-- by quarter

select pizza_sales.pizza_size ,sum(pizza_sales.total_price) as total_sales 
,cast(sum(pizza_sales.total_price) * 100 / (select sum(pizza_sales.total_price) from pizza_sales where DATEPART(QUARTER,order_date)=1) as decimal(10,2)) as PCT
from pizza_sales
where DATEPART(QUARTER,order_date)=1
group by pizza_sales.pizza_size
order by PCT desc;

-- total pizza sold by pizza category

select pizza_sales.pizza_category as pizza_category, SUM(pizza_sales.quantity) as Total_pizza_sold
from pizza_sales
group by pizza_sales.pizza_category

-- top 5 best sellers by revenue ,totalQuantity,total orders

 select top 5 pizza_sales.pizza_name AS PIZZA_NAME ,SUM(pizza_sales.total_price) as totalRevenue
 from pizza_sales
 group by pizza_sales.pizza_name
 order by SUM(pizza_sales.total_price) desc

 select top 5 pizza_sales.pizza_name AS PIZZA_NAME ,SUM(pizza_sales.quantity) as totalQuantity
 from pizza_sales
 group by pizza_sales.pizza_name 
 order by SUM(pizza_sales.quantity ) desc

 
 select top 5 pizza_sales.pizza_name AS PIZZA_NAME ,COUNT(distinct pizza_sales.order_id) as totalOrders
 from pizza_sales
 group by pizza_sales.pizza_name 
 order by COUNT(distinct pizza_sales.order_id)  desc


--top 5 worst sellers by revenue ,totalQuantity,total orders


 select top 5 pizza_sales.pizza_name AS PIZZA_NAME ,SUM(pizza_sales.total_price) as totalRevenue
 from pizza_sales
 group by pizza_sales.pizza_name
 order by SUM(pizza_sales.total_price) asc

  select top 5 pizza_sales.pizza_name AS PIZZA_NAME ,SUM(pizza_sales.quantity) as totalQuantity
 from pizza_sales
 group by pizza_sales.pizza_name 
 order by SUM(pizza_sales.quantity ) asc

 select top 5 pizza_sales.pizza_name AS PIZZA_NAME ,COUNT(distinct pizza_sales.order_id) as totalorders
 from pizza_sales
 group by pizza_sales.pizza_name 
 order by COUNT(distinct pizza_sales.order_id)  asc























