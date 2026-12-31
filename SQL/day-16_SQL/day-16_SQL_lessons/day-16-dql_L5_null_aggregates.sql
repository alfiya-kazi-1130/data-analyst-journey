-- Project : 60-Day Retail Data Analyst Bootcamp
-- Group   : DQL
-- Lesson  : L5 - NULL in aggregates and CASE
-- Platform: PostgreSQL 19 (pgAdmin)
-- Database: retail
-- Tables  : storesales, pq_returns, pq_region_managers, region_targets

-- Q1: Compare COUNT(*), COUNT(return_reason) and
--     COUNT(DISTINCT return_reason) after a LEFT JOIN.
SELECT COUNT(*) AS total_lines,COUNT(r.return_reason) AS returned_line , COUNT(DISTINCT r.return_reason) AS distinct_return_reasons FROM storesales AS s
LEFT JOIN pq_returns AS r
ON r.order_id = s.order_id;

-- Q2: Show AVG(sales_target) over all joined regions, first
--     ignoring NULL and then treating NULL as 0.
SELECT ROUND(AVG(COALESCE(sales_target,0)),2) AS treating_null_zero  , ROUND(AVG(NULLIF(sales_target , 0)),2) AS ignoring_null FROM  pq_region_managers as p
FULL JOIN region_targets AS r
ON r.region= p.region;


-- Q3: Label each region 'No Manager', 'No Target' or
--     'Complete' using CASE with IS NULL.

SELECT COALESCE(p.region,r.region,'no region') AS region, 
	CASE 
		WHEN p.manager IS NULL THEN 'No Manager' 
		WHEN r.sales_target IS NULL THEN 'No Target' 
		ELSE 'Complete'
	END  AS region_label
FROM region_targets AS r
FULL JOIN pq_region_managers AS p
ON r.region = p.region;


-- Q4: Show the return rate for each region, using 0
--     when a region has no returns.

SELECT COALESCE(s.region,'no region') AS region,
ROUND(COALESCE(100.0*COUNT(DISTINCT CASE WHEN return_reason IS NOT NULL THEN s.order_id end)/
COUNT(DISTINCT s.order_id),0),2) AS return_rate  FROM storesales AS s
LEFT JOIN pq_returns as r 
ON r.order_id= s.order_id
GROUP BY s.region;

-- Q5: Sort the joined regions by sales_target, highest
--     first, with NULL last.

SELECT COALESCE(p.region,r.region,'no region') AS region , SUM(r.sales_target) AS total_sales_target  FROM region_targets AS r
FULL JOIN pq_region_managers AS p
ON r.region = p.region
GROUP BY p.region,r.region
ORDER BY r.sales_target DESC NULLS LAST;






