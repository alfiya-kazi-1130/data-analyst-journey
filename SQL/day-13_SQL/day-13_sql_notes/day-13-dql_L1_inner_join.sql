-- Project : 60-Day Retail Data Analyst Bootcamp
-- Group   : DQL
-- Lesson  : L1 - INNER JOIN
-- Platform: PostgreSQL 19 (pgAdmin)
-- Database: retail
-- Tables  : storesales, pq_returns

-- Q1: Show order_id, customer_name and sales for
--     returned orders. First 10 rows.

SELECT s.order_id,s.customer_name, s.sales 
FROM storesales AS s
INNER JOIN pq_returns AS p
ON p.order_id = s.order_id
LIMIT 10;


-- Q2: How many different orders were returned?
SELECT COUNT(DISTINCT s.order_id ) AS returned_order FROM storesales AS s
INNER JOIN pq_returns AS p
ON s.order_id = p.order_id

-- Q3: What are the total sales and total profit
--     of returned orders?

SELECT SUM(s.sales) AS total_sales,
SUM(s.profit) AS total_prfit
	FROM storesales AS s
INNER JOIN pq_returns AS p
	ON s.order_id= p.order_id;

-- Q4: Show the number of returned orders in each region,
--     highest first.
SELECT COUNT(DISTINCT s.order_id) AS total_returned,s.region FROM storesales AS s
INNER JOIN pq_returns AS p
ON p.order_id = s.order_id
GROUP BY region
ORDER BY total_returned DESC;

-- Q5: Show the top 5 sub-categories by returned sales.
SELECT s.sub_category ,SUM(s.sales) AS returned_sales FROM storesales AS s
INNER JOIN pq_returns AS p
ON p.order_id = s.order_id
GROUP BY sub_category
ORDER BY returned_sales DESC
LIMIT 5;







