-- Project : 60-Day Retail Data Analyst Bootcamp
-- Group   : DQL
-- Lesson  : L3 - JOIN with GROUP BY and HAVING
-- Platform: PostgreSQL 19 (pgAdmin)
-- Database: retail
-- Tables  : storesales, pq_returns

-- Q1: Show the number of returned orders for each
--     return_reason, highest first.
SELECT return_reason, COUNT(order_id) AS returned_orders 
FROM pq_returns
GROUP BY return_reason
ORDER BY returned_orders DESC;

-- Q2: Show total sales and total profit of returned
--     orders for each return_reason.

SELECT p.return_reason,SUM(s.sales) AS total_sales ,
	SUM(s.profit) AS total_profit  FROM storesales AS s
	LEFT JOIN pq_returns AS p
	ON s.order_id = p.order_id
	WHERE p.return_reason IS NOT NULL
	GROUP BY p.return_reason;
	
-- Q3: Show states with at least 20 returned orders,
--     highest first.

SELECT s.state , COUNT (DISTINCT p.order_id) AS returned_order FROM storesales AS s
INNER JOIN pq_returns AS p
ON s.order_id = p.order_id
GROUP BY state
HAVING COUNT(DISTINCT p.order_id) >= 20
ORDER BY returned_order DESC;

-- Q4: For each category, show total orders, returned
--     orders and return rate (2 decimals).

SELECT category, COUNT(DISTINCT s.order_id) AS total_order,
		COUNT(DISTINCT p.order_id) AS total_returned ,
		ROUND(100.0 * COUNT(DISTINCT p.order_id) / COUNT(DISTINCT s.order_id), 2) AS return_rate
FROM storesales AS s
	LEFT JOIN pq_returns AS p
	ON s.order_id = p.order_id
GROUP BY s.category;


-- Q5: Show sub-categories with an order return rate
--     above 8%, highest first.

SELECT s.sub_category,
       ROUND(100.0 * COUNT(DISTINCT p.order_id)
             / COUNT(DISTINCT s.order_id), 2) AS return_rate
FROM storesales AS s
LEFT JOIN pq_returns AS p
    ON s.order_id = p.order_id
GROUP BY s.sub_category
HAVING 100.0 * COUNT(DISTINCT p.order_id)
       / COUNT(DISTINCT s.order_id) > 8
ORDER BY return_rate DESC;
