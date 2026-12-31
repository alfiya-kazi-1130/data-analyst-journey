-- Project : 60-Day Retail Data Analyst Bootcamp
-- Group   : DQL
-- Lesson  : L2 - COALESCE
-- Platform: PostgreSQL 19 (pgAdmin)
-- Database: retail
-- Tables  : storesales, pq_returns, pq_region_managers, region_targets

-- Q1: Show order_id, sales and return_reason, replacing
--     NULL with 'Not Returned'. First 15 rows.

SELECT s.order_id, sales, COALESCE(p.return_reason ,'Not Returned') AS return_reason  FROM storesales AS s
LEFT JOIN pq_returns AS p
ON s.order_id=p.order_id
limit 15;


-- Q2: Count distinct orders for each return_reason,
--     including 'Not Returned'.
SELECT COUNT(DISTINCT s.order_id) AS total_orders , COALESCE(return_reason, 'Not Returned') AS return_reagion FROM storesales AS s
LEFT JOIN pq_returns AS p
ON s.order_id= p.order_id
GROUP BY return_reason, return_reagion;

-- Q3: FULL JOIN managers and targets. Show region,
--     manager ('No Manager' if missing) and sales_target
--     (0 if missing).

SELECT COALESCE(r.region,m.region,'no region') AS region, COALESCE(m.manager,'No Manager') AS manager,COALESCE(r.sales_target,0) AS sales_target FROM region_targets AS r
FULL JOIN pq_region_managers AS m
ON m.region=r.region;


-- Q4: For each target region, show total sales, showing
--     0 where there are no sales.

SELECT  r.region ,COALESCE(SUM(sales),0) AS total_sales FROM storesales AS s
RIGHT JOIN region_targets AS r
ON r.region= s.region
GROUP BY r.region;

-- Q5: For each sub_category, show sales of returned
--     lines, showing 0 instead of NULL.

SELECT s.sub_category,COALESCE(SUM(s.sales) FILTER (WHERE p.return_reason IS NOT NULL),0) AS total_sales FROM storesales AS s
LEFT JOIN pq_returns AS p
ON p.order_id= s.order_id
GROUP BY sub_category;

