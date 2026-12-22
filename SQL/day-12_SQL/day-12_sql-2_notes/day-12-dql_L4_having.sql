-- Project : 60-Day Retail Data Analyst Bootcamp
-- Group   : DQL
-- Lesson  : L4 - HAVING
-- Platform: PostgreSQL 19 (pgAdmin)
-- Database: retail
-- Tables  : storesales

-- Q1: Show sub-categories whose total profit is negative,
--     biggest loss first.
SELECT sub_category , SUM(profit)  FROM storesales
GROUP BY sub_category
HAVING SUM(profit) < 0
ORDER BY SUM(profit) ASC;

-- Q2: Show states with total sales above 100000,
--     highest first.

SELECT state , SUM(sales) FROM storesales
GROUP BY state
HAVING SUM(sales)> 100000
ORDER BY SUM(sales) DESC;


-- Q3: Show customers with more than 10 different orders.

SELECT customer_name , COUNT(DISTINCT order_id) FROM storesales
GROUP BY customer_name
HAVING COUNT(DISTINCT order_id)> 10;

-- Q4: For discounted lines only, show sub-categories
--     whose total profit is below -5000.
SELECT sub_category, SUM(profit) FROM storesales
WHERE discount > 0
GROUP BY sub_category
HAVING SUM(profit) < -5000;

-- Q5: Show the top 5 cities by total profit, counting only
--     cities with at least 50 sales lines.

SELECT city , SUM(profit) FROM storesales
GROUP BY city 
HAVING COUNT(sales) >= 50
ORDER BY SUM(profit) DESC
LIMIT 5;