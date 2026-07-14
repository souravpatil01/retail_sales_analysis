SHOW DATABASES;

CREATE database retail_sales;

use retail_sales;

select * from orders; 


-- Find total sales and total profit by category
select category, sum(sale_price) as tol_sales , sum(profit) as tot_profit
from orders
group by category;


-- Which sub-category generated the highest sales
select sub_category, sum(sale_price) as tot_sales
from orders
group by sub_category
limit 1;


-- Find the total profit earned in each region
select region, sum(profit) as tot_profit
from orders
group by region;


-- Which state has the highest sales
select state, sum(sale_price) as sales
from orders
group by state
limit 1;


-- Find the average discount given in each category
select category, avg(discount) as avg_discount
from orders
group by category;


-- Which products resulted in a loss
select product_id, sale_price, profit
from orders
where profit < 0;


-- Find the top 3 cities by profit
select city, sum(profit) as tot_profit
from orders
group by city
order by tot_profit desc
limit 3;

-- find top 10 highest revenue generating products
select order_id, sum(sale_price) as tot_revenue
from orders
group by order_id
order by tot_revenue desc 
limit 10;


-- Find categories where the average discount is greater than the overall average discount
select category, avg(discount) as avg_discount
from orders
group by category
having avg_discount >
(select avg(discount)
from orders);


-- Find the second highest selling sub-category in each category
with cte as (select category, sub_category, sum(sale_price) as tot_sales
from orders
group by category, sub_category)
select * 
from (select *, row_number() over (partition by category order by tot_sales) as rn
from cte
) A
where rn = 2;


-- Find customers (cities) whose total sales are above the average sales of all cities
select city, sum(sale_price) as sales
from orders
group by city
having sales >
( select avg(city_sales)
from (select sum(sale_price) as city_sales
from orders
group by city) A 
);


-- Find each category's contribution (%) to total sales
select category, sum(sale_price) sales, sum(sale_price)*100/(select sum(sale_price) from orders) as contribution_pct
from orders
group by category;


-- find top 5 highest selling products in each reagion
with sales as (select region, product_id, sum(sale_price) as sale
from orders
group by region, product_id)
select * from(
select *, row_number() over (partition by region order by sale desc) as rn
from sales) A
where rn<=5;


-- find month over month growth comparison for 2022 and 2023 sales
select monthname(order_date) as month, year(order_date) as year, round(sum(sale_price),0) as sales
from orders
group by month, year
order by month, year;


-- for each category which month had highest sales
with cte as(select category, sum(sale_price) as sales, monthname(order_date) as month
from orders
group by category, month)
select * from(
select *, row_number() over(partition by category order by sales desc) as rn
from cte) A
where rn = 1 ;

