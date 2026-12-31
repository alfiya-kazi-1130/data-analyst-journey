-- Project : 60-Day Retail Data Analyst Bootcamp
-- Group   : DQL
-- Lesson  : L3 - NULLIF and safe division
-- Platform: PostgreSQL 19 (pgAdmin)
-- Database: retail
-- Tables  : storesales, pq_returns, region_targets

-- Q1: Show profit margin (profit / sales) for each
--     sub_category using NULLIF, 2 decimals.

SELECT sub_category ,ROUND(SUM(profit)/NULLIF(SUM(sales),0),2) AS profit_margin FROM storesales 

GROUP BY sub_category ;

-- Q2: For each target region, show actual sales and the
--     percentage of target achieved.
SELECT r.region, COALESCE (SUM(s.sales) ,0) AS actual_sale , ROUND(100.0* COALESCE (SUM(s.sales),0)/ NULLIF(r.sales_target ,0),2) AS percentage FROM storesales AS s
RIGHT JOIN region_targets AS r
ON r.region= s.region
GROUP BY r.region;

-- Q3: For each sub_category, show loss lines, profit
--     lines and loss lines per profit line. Avoid
--     divide-by-zero.
SELECT sub_category,COUNT(case when profit< 0 then profit end ) AS loss_line, COUNT(case when profit> 0 then profit end) AS profit_line ,  ROUND (1.0*COUNT(case when profit< 0 then profit end )/NULLIF(COUNT(case when profit> 0 then profit end),0),2) AS loss_lines_per_profit FROM storesales 
GROUP BY sub_category;

-- Q4: Show order_id and discount, turning a 0 discount
--     into NULL. First 15 rows.
SELECT order_id,NULLIF(discount,0) AS discount FROM storesales 
LIMIT 15;


-- Q5: Show the average discount of all lines and of
--     discounted lines only, using NULLIF.

SELECT sub_category,ROUND(AVG(discount),4) AS average_of_all_lines, ROUND(AVG(NULLIF(discount,0)),4) AS average_discounted_lines FROM storesales 
GROUP BY sub_category;


