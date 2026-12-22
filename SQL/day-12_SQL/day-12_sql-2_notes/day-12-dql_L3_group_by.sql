-- Project : 60-Day Retail Data Analyst Bootcamp
-- Group   : DQL
-- Lesson  : L3 - GROUP BY
-- Platform: PostgreSQL 19 (pgAdmin)
-- Database: retail
-- Tables  : storesales

-- Q1: Show total sales for each region, highest first.

SELECT SUM(sales),region FROM storesales
GROUP BY region
ORDER BY SUM(sales) DESC;

-- Q2: Show total profit for each category, lowest first.

SELECT SUM(profit) AS total_profit ,category FROM storesales
GROUP BY category
ORDER BY SUM(profit) ASC;

-- Q3: Show the number of different orders in each segment.

SELECT COUNT(DISTINCT order_id) ,segment FROM storesales
GROUP BY segment;


-- Q4: Show total sales and total profit for each
--     category and sub_category, sorted by category,
--     then profit lowest first.

SELECT category, sub_category, SUM(sales) AS total_sales, SUM(profit) AS total_profit FROM storesales
GROUP BY category, sub_Category
ORDER BY category , SUM(profit) ASC;

-- Q5: For orders with a discount above 0, show the number
--     of sales lines and total profit for each region.

SELECT COUNT(sales) AS sales_line,SUM(profit) AS total_profit,region FROM storesales
WHERE discount > 0
GROUP BY region;




-- Result notes:
-- Q1:
-- Q2:
-- Q3:
-- Q4:
-- Q5: