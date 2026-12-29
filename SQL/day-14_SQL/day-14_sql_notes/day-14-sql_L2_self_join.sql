-- Project : 60-Day Retail Data Analyst Bootcamp
-- Group   : DQL
-- Lesson  : L2 - Self Join
-- Platform: PostgreSQL 19 (pgAdmin)
-- Database: retail
-- Tables  : storesales, pq_region_managers

-- Q1: Show every possible pair of managers, with each
--     pair appearing only once.
SELECT p.manager as first_manager ,q.manager as second_manager FROM pq_region_managers AS p
INNER JOIN pq_region_managers AS q
on p.manager <q.manager;


-- Q2: For order CA-2013-152156, show the pairs of
--     products bought together.

select s.order_id as order_idss , p.product_name as product_1, s.product_name as product_2 from storesales as s 
inner join storesales as p 
on s.order_id = p.order_id
where s.order_id = 'CA-2013-152156'
and s.row_id > p.row_id;


-- Q3: How many different orders contain both 'Chairs'
--     and 'Tables' (sub_category)?
SELECT count(DISTINCT a.order_id) FROM storesales AS a
INNER JOIN storesales AS b
ON a.order_id = b.order_id
WHERE a.sub_category ='Chairs'
AND b.sub_category= 'Tables';


-- Q4: Show the top 10 sub-category pairs by number of
--     different orders.
Select a.sub_category as first_category, b.sub_category as second_category,count(distinct a.order_id) as total_orders from storesales as a
inner join  storesales as b 
ON a.order_id = b.order_id
where a.sub_category < b.sub_category
group by a.sub_category, b.sub_category
order by  total_orders DESC
limit 10;


-- Q5: Show the top 5 sub-categories bought together
--     with 'Binders'.
--     different orders.
Select a.sub_category as first_category, b.sub_category as second_category,count(distinct a.order_id) as total_orders from storesales as a
inner join  storesales as b 
ON a.order_id = b.order_id
where a.sub_category = 'Binders'
AND b.sub_category <> 'Binders'
group by  a.sub_category ,b.sub_category
order by  total_orders DESC
limit 5;

