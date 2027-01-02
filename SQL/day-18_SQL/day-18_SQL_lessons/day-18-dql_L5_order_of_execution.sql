-- Project : 60-Day Retail Data Analyst Bootcamp
-- Group   : DQL
-- Lesson  : L5 - Order of execution
-- Platform: PostgreSQL 19 (pgAdmin)
-- Database: retail
-- Tables  : storesales



-- Q1: Run: SELECT sales - profit AS cost FROM storesales
--     WHERE cost > 1000;  Write why it fails, then fix it.
select sales - profit as cost from storesales 
where cost>1000;

SELECT sales-profit AS cost FROM storesales 
WHERE sales-profit >1000;

-- Q2: Show sub_categories with total sales above
--     100000 in 2014.
SELECT sub_category, SUM(sales) AS total_sales
FROM storesales
WHERE EXTRACT(year FROM order_date::date) = 2014    
GROUP BY sub_category
HAVING SUM(sales) > 100000
ORDER BY total_sales DESC;

-- Q3: Show the top 5 states by profit, counting only
--     lines with a discount.
SELECT state ,SUM(profit) as profit,count(*) as discount_lines FROM storesales 
WHERE discount>0
GROUP BY state
order by profit desc
limit 5;

-- Q4: Show customers with more than 10 orders and total
--     sales above 5000.
SELECT customer_name ,COUNT(DISTINCT order_id), SUM(sales) AS total_Sale FROM storesales
GROUP BY customer_name
HAVING COUNT(DISTINCT order_id) > 10 and SUM(sales) > 5000
ORDER BY total_Sale DESC;

-- Q5: In comments, number the run order of each clause
--     in your Q4 query.
-- Run order of the Q4 query:
-- 1. FROM     : take the storesales table
-- 2. GROUP BY : make one group per customer
-- 3. HAVING   : keep customers with more than 10 orders
--               and sales above 5000
-- 4. SELECT   : show name, order count and total sales
-- 5. ORDER BY : sort by total sales, highest first



