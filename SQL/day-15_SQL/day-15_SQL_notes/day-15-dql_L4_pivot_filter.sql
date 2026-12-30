-- Project : 60-Day Retail Data Analyst Bootcamp
-- Group   : DQL
-- Lesson  : L4 - Pivot with CASE and FILTER
-- Platform: PostgreSQL 19 (pgAdmin)
-- Database: retail
-- Tables  : storesales

-- Q1: Show sales for each region with one column per
--     category.
select region,sum( case when category='Furniture' then sales end) as Furniture,
sum( case when category='Office Supplies' then sales end) as Office_Supplies ,
sum( case when category='Technology' then sales end) as Technology
from storesales 
group by region;

-- Q2: Show sales for each category with one column per
--     segment.
select category,
       sum(case when segment = 'Consumer' then sales end) as consumer,
       sum(case when segment = 'Corporate' then sales end) as corporate,
       sum(case when segment = 'Home Office' then sales end) as home_office
from storesales
group by category;

-- Q3: Rewrite Q1 using SUM(sales) FILTER (WHERE ...).
select region,
       sum(sales) filter (where category = 'Furniture') as furniture,
       sum(sales) filter (where category = 'Office Supplies') as office_supplies,
       sum(sales) filter (where category = 'Technology') as technology
from storesales
group by region;
-- Q4: For each region, count distinct orders for each
--     ship_mode, one column per ship_mode.

select region, count(distinct case when ship_mode = 'Standard Class' then order_id end) as Standard_Class,
count(distinct case when ship_mode = 'Second Class' then order_id end) as Second_Class,
count(distinct case when ship_mode = 'Same Day' then order_id end) as Same_Day,
count(distinct case when ship_mode = 'First Class' then order_id end) as First_Class
from storesales
GROUP BY region;

-- Q5: For each sub_category, show each region's profit in
--     separate columns, showing 0 instead of NULL.

select sub_category,
       coalesce(sum(profit) filter (where region = 'South'), 0) as south_profit,
       coalesce(sum(profit) filter (where region = 'West'), 0) as west_profit,
       coalesce(sum(profit) filter (where region = 'East'), 0) as east_profit,
       coalesce(sum(profit) filter (where region = 'Central'), 0) as central_profit
from storesales
group by sub_category;