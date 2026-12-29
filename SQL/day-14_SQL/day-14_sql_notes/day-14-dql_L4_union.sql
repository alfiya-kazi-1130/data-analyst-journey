-- Project : 60-Day Retail Data Analyst Bootcamp
-- Group   : DQL
-- Lesson  : L4 - UNION and UNION ALL
-- Platform: PostgreSQL 19 (pgAdmin)
-- Database: retail
-- Tables  : storesales, pq_returns, pq_region_managers,
--           region_targets

-- Q1: Show one list of all regions from
--     pq_region_managers and region_targets, without
--     duplicates.

SELECT region from pq_region_managers
union
SELECT region from region_targets
order by region;


-- Q2: Show the same list keeping duplicates. How many
--     more rows do you get than in Q1?
SELECT region from pq_region_managers
union all
SELECT region from region_targets
order by region;

-- Q3: Show the top 3 and bottom 3 sub-categories by
--     total sales in one result, with a column saying
--     'Top' or 'Bottom'.
(SELECT 'top' AS rank_type, SUM(sales) AS total_sales, sub_category
 FROM storesales
 GROUP BY sub_category
 ORDER BY total_sales DESC     
 LIMIT 3)
UNION ALL
(SELECT 'bottom' AS rank_type, SUM(sales) AS total_sales, sub_category
 FROM storesales
 GROUP BY sub_category
 ORDER BY total_sales ASC
 LIMIT 3)
ORDER BY rank_type DESC, total_sales DESC;   


-- Q4: Show total sales for each category, with a
--     'Grand Total' row at the end.
select category, total_sales from (select category, sum(sales) as total_sales,1 as sort_order from storesales 
group by category
Union all
select 'Grand_total', sum(sales) ,2 as sort_order from storesales) as report
order by sort_order,category ;


-- Q5: Show the number of orders and total sales for
--     'Returned' and 'Not Returned' orders, as two rows.

(select 'Returned' as order_status ,count( distinct s.order_id),sum(s.sales) from storesales as s
left join pq_returns as p
on p.order_id = s.order_id
where return_reason is not null)
union all
(select 'Not returned' as order_status,count(distinct s.order_id),sum(s.sales) from storesales as s
left join pq_returns as p
on p.order_id = s.order_id
where return_reason is null );
