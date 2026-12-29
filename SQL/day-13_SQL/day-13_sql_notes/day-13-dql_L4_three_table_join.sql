-- Project : 60-Day Retail Data Analyst Bootcamp
-- Group   : DQL
-- Lesson  : L4 - Three-table JOIN
-- Platform: PostgreSQL 19 (pgAdmin)
-- Database: retail
-- Tables  : storesales, pq_returns, pq_region_managers
SELECT * From pq_returns;
SELECT * From pq_region_managers;
SELECT * From storesales;

-- Q1: Show order_id, region, manager, sales and
--     return_reason, sorted by order_id. First 15 rows.

SELECT s.order_id,m.region,m.manager,s.sales,p.return_reason FROM storesales as s
LEFT JOIN pq_returns AS p
ON p.order_id = s.order_id
LEFT JOIN pq_region_managers AS m
ON m.region = s.region
ORDER BY s.order_id ASC
LIMIT 15;


-- Q2: Show total sales and total profit for each
--     manager, highest sales first.
SELECT SUM(s.sales) AS total_sales, SUM(s.profit) AS total_profit ,m.manager FROM storesales AS s
INNER JOIN pq_region_managers AS m
ON m.region = s.region
GROUP BY m.manager
ORDER BY SUM(s.sales) DESC;


-- Q3: For each manager, show total orders and
--     returned orders.
SELECT m.manager,COUNT(DISTINCT s.order_id) AS total_order, 
	COUNT(DISTINCT p.order_id) AS returned_orders
	FROM storesales AS s
	LEFT JOIN pq_returns AS p
		ON p.order_id = s.order_id
	LEFT JOIN pq_region_managers AS m
		ON m.region = s.region
GROUP BY m.manager ;

-- Q4: For each manager, show the order return rate
--     (2 decimals), highest first.
SELECT m.manager,ROUND(100.0*COUNT(DISTINCT p.order_id)/
	COUNT(DISTINCT s.order_id),2) AS order_return_rate
	FROM storesales AS s
	LEFT JOIN pq_returns AS p
		ON p.order_id = s.order_id
	LEFT JOIN pq_region_managers AS m
		ON m.region = s.region
GROUP BY m.manager
ORDER BY order_return_rate DESC;

-- Q5: Show each manager's number of 'Damaged'
--     returned orders, highest first.

SELECT m.manager,COUNT(DISTINCT s.order_id) AS damaged_returned_order
	FROM storesales AS s
	LEFT JOIN pq_returns AS p
		ON p.order_id = s.order_id
	LEFT JOIN pq_region_managers AS m
		ON m.region = s.region
WHERE p.return_reason = 'Damaged'
GROUP BY m.manager
ORDER BY damaged_returned_order desc;


