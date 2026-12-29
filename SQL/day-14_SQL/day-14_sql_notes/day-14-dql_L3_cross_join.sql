-- Project : 60-Day Retail Data Analyst Bootcamp
-- Group   : DQL
-- Lesson  : L3 - CROSS JOIN
-- Platform: PostgreSQL 19 (pgAdmin)
-- Database: retail
-- Tables  : storesales, pq_region_managers, region_targets

-- Q1: Show every combination of manager and category.
select m.manager AS manager_name ,s.category  as category_name from pq_region_managers  as m
cross join (select distinct category from storesales ) as s;



-- Q2: How many combinations of region and sub_category
--     are possible in storesales?
SELECT count(*) from (select distinct region from pq_region_managers) as r
cross join (select distinct sub_category  from storesales  ) as c;


-- Q3: Show total sales for every target region and
--     segment combination, showing 0 where there are
--     no sales.
select r.region ,c.segment,coalesce(sum(sales),0) as total_sales from region_targets as r 
cross join (select distinct segment from  storesales) as c
left join storesales as s 
on s.region = r.region
and c.segment = s.segment 
group by r.region, c.segment
order  by r.region, c.segment; 

-- Q4: Using the target regions, find the region and
--     sub_category combinations with no sales.
select r.region, s.sub_category from region_targets as r 
cross join (select distinct sub_category from storesales ) as s
left join storesales as t
on t.region = r.region
and t.sub_category = s.sub_category
where t.sales is null 
group by r.region , s.sub_category;


-- Q5: Split each region's sales_target equally across
--     the 3 categories. Show region, category,
--     category_target, actual_sales and gap
--     (actual - target). Round to 2 decimals.
SELECT r.region,
       c.category,
       ROUND(r.sales_target::numeric / 3, 2) AS category_target,
       ROUND(COALESCE(SUM(s.sales), 0)::numeric, 2) AS actual_sales,
       ROUND(COALESCE(SUM(s.sales), 0)::numeric
             - r.sales_target::numeric / 3, 2) AS gap
FROM region_targets AS r
CROSS JOIN (SELECT DISTINCT category FROM storesales) AS c
LEFT JOIN storesales AS s
       ON s.region = r.region
      AND s.category = c.category
GROUP BY r.region, c.category, r.sales_target
ORDER BY r.region, c.category;







