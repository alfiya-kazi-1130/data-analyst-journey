-- Project : 60-Day Retail Data Analyst Bootcamp
-- Group   : DQL
-- Lesson  : L1 - NULL basics
-- Platform: PostgreSQL 19 (pgAdmin)
-- Database: retail
-- Tables  : storesales, pq_returns, pq_region_managers,
--           region_targets

-- Q1: After a LEFT JOIN with pq_returns, show in one row:
--     all rows, rows with a return_reason and rows
--     without one.

SELECT COUNT(*) AS total_rows, COUNT(p.order_id) as returned_lines ,COUNT(s.Order_id) FILTER ( WHERE return_reason IS NULL ) AS non_returned_lines FROM storesales AS s 
LEFT JOIN pq_returns AS p
ON s.order_id = p.order_id;

-- Q2: How many distinct orders were never returned?

SELECT COUNT(DISTINCT s.order_id) AS total_non_returned_orders FROM storesales AS s
LEFT JOIN pq_returns AS p
ON s.order_id=p.order_id
WHERE return_reason IS NULL;

-- Q3: FULL JOIN pq_region_managers and region_targets.
--     Show region, manager and sales_target.

SELECT COALESCE(p.region,s.region,'No Region') AS region, COALESCE(p.manager,'No Manager') AS manager, COALESCE(s.sales_target,0) AS sales_target FROM pq_region_managers AS p
FULL JOIN region_targets AS s
ON s.region= p.region;


-- Q4: From Q3, show only regions where the manager or
--     the target is missing.

SELECT p.manager , s.sales_target , COALESCE(p.region,s.region,'No Region') AS Region FROM pq_region_managers AS p
FULL JOIN region_targets AS s
ON s.region= p.region
WHERE p.manager IS NULL OR s.sales_target IS NULL;


-- Q5: Count the rows using return_reason = NULL, then
--     using IS NULL. Write a comment explaining the
--     difference.

SELECT COUNT(DISTINCT s.order_id) AS total_non_returned_orders FROM storesales AS s
LEFT JOIN pq_returns AS p
ON s.order_id=p.order_id
WHERE return_reason = NULL;

-- It gives 0

SELECT COUNT(DISTINCT s.order_id) AS total_non_returned_orders FROM storesales AS s
LEFT JOIN pq_returns AS p
ON s.order_id=p.order_id
WHERE return_reason IS NULL;

-- It gives 4609