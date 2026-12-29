-- Project : 60-Day Retail Data Analyst Bootcamp
-- Group   : DQL
-- Lesson  : L1 - RIGHT and FULL JOIN
-- Platform: PostgreSQL 19 (pgAdmin)
-- Database: retail
-- Tables  : pq_region_managers, region_targets, storesales

-- Q1: Show all regions from both small tables, with
--     manager and sales_target.


SELECT p.region, p.manager, r.sales_target FROM pq_region_managers AS p
FULL OUTER JOIN region_targets AS r
ON r.region = p.region ;

-- Q2: Show only the regions that are missing from one
--     of the two tables.
SELECT COALESCE(p.region, r.region) AS region, p.manager , r.sales_target FROM pq_region_managers AS p
FULL OUTER JOIN region_targets AS r
ON r.region = p.region 
WHERE p.region IS NULL
OR r.region IS NULL;
	   
-- Q3: Use RIGHT JOIN to show every target region with
--     its manager.
SELECT r.region, p.manager , r.sales_target FROM pq_region_managers AS p
RIGHT JOIN region_targets AS r
ON r.region = p.region;

-- Q4: Rewrite Q3 using LEFT JOIN.
--     its manager.
SELECT r.region, p.manager , r.sales_target FROM region_targets AS r 
LEFT JOIN  pq_region_managers AS p
ON r.region = p.region;

-- Q5: Show each target region with its sales_target and
--     actual total sales, keeping North.
SELECT * FROM storesales;
SELECT * FROM pq_region_managers;
SELECT * FROM region_targets;

SELECT r.region, r.sales_target,SUM(s.sales) AS actual_total_sales FROM  storesales AS s
RIGHT JOIN region_targets as r
ON r.region = s.region
group by r.region;
