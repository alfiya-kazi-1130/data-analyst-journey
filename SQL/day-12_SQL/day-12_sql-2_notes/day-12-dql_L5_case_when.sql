-- Project : 60-Day Retail Data Analyst Bootcamp
-- Group   : DQL
-- Lesson  : L5 - CASE WHEN
-- Platform: PostgreSQL 19 (pgAdmin)
-- Database: retail
-- Tables  : storesales

-- Q1: Show order_id, sales and a column order_size:
--     'Large' for 1000 or more, 'Medium' for 200 up to
--     below 1000, 'Small' for the rest.

SELECT order_id,sales,
	case
		 WHEN sales>= 1000 THEN 'Large'
		 WHEN sales >= 200 THEN 'Medium'
		 ELSE 'Small'
    END AS order_size
FROM storesales;

-- Q2: Count the sales lines in each order_size.
SELECT 
	case
		 WHEN sales >= 1000 THEN 'Large'
		 WHEN sales >= 200 THEN 'Medium'
		 ELSE 'Small'
    END  AS order_size, COUNT(*) as line_count
FROM storesales
GROUP BY order_size;

-- Q3: Show total profit for each discount band:
--     'No Discount' (0), 'Low' (above 0 up to 0.2),
--     'High' (above 0.2).
SELECT SUM(profit),
	CASE
		WHEN discount = 0 THEN 'No Discount'
		WHEN discount <= 0.2 THEN 'Low'
		WHEN discount > 0.2 THEN 'High'
	END AS discount_band
FROM storesales
GROUP BY discount_band;

-- Q4: For each region, show the number of loss-making
--     lines and the total number of lines.
SELECT region, COUNT(*) AS total_number,
	SUM(CASE
		WHEN profit >0 THEN 0
		WHEN profit < 0 THEN 1
	END) AS loss_making
FROM storesales
GROUP BY region;

-- Q5: For each category, show loss-making lines as a
--     percentage of all lines, rounded to 2 decimals.

SELECT category, ROUND(100.0*SUM(CASE
		WHEN profit >0 THEN 0
		WHEN profit < 0 THEN 1
	END ) /COUNT(*),2) AS percentage_of_all_lines
FROM storesales
GROUP BY category;

