-- Project : 60-Day Retail Data Analyst Bootcamp
-- Group   : DQL
-- Lesson  : L5 - INTERSECT and EXCEPT
-- Platform: PostgreSQL 19 (pgAdmin)
-- Database: retail
-- Tables  : storesales, pq_returns, pq_region_managers,
--           region_targets

-- Q1: Show the regions present in both
--     pq_region_managers and region_targets.
select region from pq_region_managers
intersect 
select region from region_targets;

-- Q2: Show the target regions that have no sales.
select region from region_targets
except 
select region from storesales ;

-- Q3: How many customers bought both 'Furniture'
--     and 'Technology'?

select count(*) AS Total_customers from (select customer_id  from storesales 
where category = 'Furniture'
intersect 
select customer_id from storesales 
where category = 'Technology') AS who_bought_both;

-- Q4: How many customers bought 'Furniture' but never
--     'Technology'?
select count(*) AS Total_customers from (select customer_id  from storesales 
where category = 'Furniture'
except 
select customer_id from storesales 
where category = 'Technology') AS who_bought_one;

-- Q5: How many orders were never returned?
select count(*) as not_returned_order from (select order_id from storesales 
except 
select order_id from pq_returns);
