-- Project : 60-Day Retail Data Analyst Bootcamp
-- Group   : DQL
-- Lesson  : L1 - Date parts (EXTRACT)
-- Platform: PostgreSQL 19 (pgAdmin)
-- Database: retail
-- Tables  : storesales

/*
DEFINITION: EXTRACT takes one part (a number) out of a date.
SYNTAX    : EXTRACT(part FROM date)
            part = year, quarter, month, day, dow (Sunday = 0)
EXAMPLE   : extract(year  from date '2026-12-31')   -> 2026
            extract(month from date '2026-12-31')   -> 12
RETAIL USE: find which year, quarter or weekday sells the most.
MISTAKE   : grouping by month only mixes all years together.
*/

-- Q1: Show order_id, order_date, year, month and
--     quarter. First 15 rows.
SELECT order_id, order_date,
EXTRACT(YEAR from  order_date::DATE) AS year,
EXTRACT(MONTH from order_date::DATE) AS month,
EXTRACT(QUARTER from order_date::DATE) AS quarter FROM storesales
LIMIT 15;

-- Q2: Show total sales and profit for each year.
SELECT SUM(sales) AS total_sales , SUM(profit) AS total_profit , EXTRACT(YEAR FROM  order_date :: DATE) AS year FROM storesales
GROUP BY year;

-- Q3: Show total sales for each year and quarter.
SELECT SUM(sales) AS total_sales ,EXTRACT(YEAR FROM order_date:: DATE) AS year, EXTRACT(QUARTER FROM order_date:: DATE) AS quarter FROM storesales
GROUP BY year,quarter;

-- Q4: Which month number (all years together) has the
--     highest sales?
SELECT  EXTRACT(MONTH FROM order_date::DATE) AS month,SUM(sales) AS total_sales FROM storesales 
GROUP BY month 
ORDER BY total_sales DESC;

-- Q5: Count distinct orders for each weekday number.

SELECT COUNT(DISTINCT order_id) ,EXTRACT(DOW FROM order_date:: DATE) AS weekday_number FROM storesales 
GROUP BY weekday_number
ORDER BY weekday_number;
