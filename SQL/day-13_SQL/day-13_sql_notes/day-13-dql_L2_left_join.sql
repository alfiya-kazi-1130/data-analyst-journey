-- Project : 60-Day Retail Data Analyst Bootcamp
-- Group   : DQL
-- Lesson  : L2 - LEFT JOIN
-- Platform: PostgreSQL 19 (pgAdmin)
-- Database: retail
-- Tables  : storesales, pq_returns

-- Q1: Show order_id, customer_name, sales and
--     return_reason for all sales lines, sorted by
--     order_id. First 15 rows.

SELECT s.order_id, s.customer_name, s.sales, p.return_reason FROM storesales AS s
LEFT JOIN pq_returns AS p
ON p.order_id = s.order_id
ORDER BY s.order_id ASC
LIMIT 15;


-- Q2: How many different orders were NOT returned?
SELECT COUNT(DISTINCT s.order_id) FROM storesales AS s
LEFT JOIN pq_returns AS p
ON s.order_id = p.order_id
WHERE p.return_reason IS NULL;

-- Q3: What are the total sales and total profit of
--     orders that were not returned?

SELECT SUM(s.sales) AS total_sales,
SUM(s.profit) AS total_profit
	FROM storesales AS s
LEFT JOIN pq_returns AS p
	ON s.order_id = p.order_id
WHERE p.return_reason IS NULL;

-- Q4: For each region, show total orders and
--     returned orders.

SELECT s.region,
COUNT(DISTINCT s.order_id) AS total_count ,
COUNT( DISTINCT p.order_id) AS total_returned_order
	FROM storesales AS s
LEFT JOIN pq_returns as p
ON p.order_id = s.order_id
GROUP BY s.region;

-- Q5: For each region, show the order return rate
--     as a percentage, rounded to 2 decimals,
--     highest first.
 SELECT s.region, ROUND(100.0* COUNT (DISTINCT p.order_id) /COUNT (DISTINCT s.order_id ) ,2) AS order_return_rate
 FROM storesales AS s
LEFT JOIN pq_returns as p
ON p.order_id = s.order_id
GROUP BY s.region
ORDER BY order_return_rate desc;

