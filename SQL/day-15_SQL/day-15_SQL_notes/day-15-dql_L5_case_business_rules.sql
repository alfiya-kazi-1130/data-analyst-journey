-- Project : 60-Day Retail Data Analyst Bootcamp
-- Group   : DQL
-- Lesson  : L5 - CASE for business rules
-- Platform: PostgreSQL 19 (pgAdmin)
-- Database: retail
-- Tables  : storesales, region_targets

-- Q1: For each target region, show actual sales, target
--     and status: 'No Sales', 'Achieved' or 'Missed'.

select r.region, coalesce (sum(s.sales),0) as actual_sales ,r.sales_target as target ,
	case
		when sum(sales) >= r.sales_target then 'Achieved'
		when sum(sales) < r.sales_target then 'Missed'
		else 'No Sales'
		end as status
		from storesales as s
		right join region_targets as r
		ON r.region = s.region
GROUP BY r.region;


-- Q2: For each sub_category, show sales, profit and an
--     action: 'Fix' (profit < 0), 'Watch' (margin below
--     10%) or 'Grow'.

SELECT sub_category,sum(sales) as total_Sales , sum(profit) as total_profit, 
	case
		when sum(profit)/sum(sales)<0 then  'Fix'
		when sum(profit)/sum(sales)< 0.10 then 'Watch'
		else 'Grow'
		end as action
FROM storesales
GROUP BY sub_category;


-- Q3: Label each customer_id 'VIP' (sales >= 10000),
--     'Regular' (sales >= 2000) or 'Occasional'. Show the
--     top 15 by sales.
select customer_id,sum(sales) as total_sales,
case
	when sum(sales)> 10000 then 'VIP'
	when sum(sales) >= 2000 then 'Regular'
	else 'Occasional'
end as label_for_customer
from storesales
group by customer_id
order by total_sales desc
limit 15;

-- Q4: Count how many customers fall in each label
--     from Q3.

SELECT label_for_customer,
    COUNT(*) AS customer_count
FROM (
    SELECT 
        CASE
            WHEN SUM(sales) > 10000 THEN 'VIP'
            WHEN SUM(sales) >= 2000 THEN 'Regular'
            ELSE 'Occasional'
        END AS label_for_customer
    FROM storesales
    GROUP BY customer_id
    ORDER BY SUM(sales) DESC
) sub
GROUP BY label_for_customer
limit 15;


-- Q5: Show total sales by region, ordered West, East,
--     Central, South using CASE in ORDER BY.
SELECT 
    region,
    SUM(sales) AS total_sales
FROM storesales
GROUP BY region
ORDER BY CASE 
    WHEN region = 'West' THEN 1
    WHEN region = 'East' THEN 2
    WHEN region = 'Central' THEN 3
    WHEN region = 'South' THEN 4
END;

