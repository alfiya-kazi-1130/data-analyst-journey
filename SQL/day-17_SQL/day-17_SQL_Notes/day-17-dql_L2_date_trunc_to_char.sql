-- Project : 60-Day Retail Data Analyst Bootcamp
-- Group   : DQL
-- Lesson  : L2 - DATE_TRUNC and TO_CHAR
-- Platform: PostgreSQL 19 (pgAdmin)
-- Database: retail
-- Tables  : storesales

/*
DEFINITION: DATE_TRUNC moves a date to the start of a period.
            TO_CHAR turns a date into readable text.
SYNTAX    : DATE_TRUNC('month', date)
            TO_CHAR(date, 'format')
EXAMPLE   : date_trunc('month', date '2026-12-31')::date -> 2026-12-01
            to_char(date '2026-12-31', 'DD-Mon-YYYY')    -> 31-Dec-2026
            to_char(date '2026-12-31', 'Mon YYYY')       -> Dec 2026
            to_char(date '2026-12-31', 'FMDay')          -> Thursday
RETAIL USE: monthly and quarterly sales reports.
MISTAKE   : sorting by the text puts Apr before Jan.
            Sort by the real date.
*/

-- Q1: Show order_date formatted like 31-Dec-2026.
--     First 15 rows.

SELECT TO_CHAR(order_date::DATE, 'DD-Mon-YYYY')  AS Date FROM storesales
LIMIT 15;

-- Q2: Show monthly total sales, oldest month first.
SELECT DATE_TRUNC('month', order_date::DATE)::DATE as month , sum(sales ) AS total_sales
FROM storesales
GROUP BY month
ORDER BY month ;

-- Q3: Show the 5 best months by sales, with a label
--     like 'Nov 2014'.

SELECT TO_cHAR(order_date::DATE ,'Mon YYYY') AS month_year, SUM(sales) AS total_sales from storesales
GROUP BY month_year
ORDER BY total_sales DESC
LIMIT 5;

-- Q4: Count distinct orders for each weekday name,
--     Monday first.

SELECT COUNT(DISTINCT order_id), TO_CHAR(order_date:: DATE ,'FMDAY') AS  weekday
from storesales 
GROUP BY weekday,EXTRACT( ISODOW FROM order_date:: DATE )
ORDER BY EXTRACT( ISODOW FROM order_date:: DATE );

-- Q5: Show quarterly profit using DATE_TRUNC.

SELECT DATE_TRUNC('quarter' ,order_date:: DATE)::DATE AS quarter ,SUM(profit) AS total_profit FROM storesales
GROUP BY quarter
ORDER  BY quarter;
