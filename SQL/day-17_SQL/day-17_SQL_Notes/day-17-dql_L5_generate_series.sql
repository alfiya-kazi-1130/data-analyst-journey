-- Project : 60-Day Retail Data Analyst Bootcamp
-- Group   : DQL
-- Lesson  : L5 - generate_series
-- Platform: PostgreSQL 19 (pgAdmin)
-- Database: retail
-- Tables  : storesales

/*
DEFINITION: generate_series makes a list of numbers or dates.
SYNTAX    : generate_series(start, stop, step)
EXAMPLE   : select generate_series(1, 5);          -> 1 2 3 4 5

            select d::date
            from generate_series(date '2026-01-01',
                 date '2026-01-03', interval '1 day') as d;
            -> 2026-01-01, 2026-01-02, 2026-01-03
RETAIL USE: show days or months with zero sales.
            Calendar first, then LEFT JOIN sales, then COALESCE.
MISTAKE   : putting a sales filter in WHERE removes the empty
            days. Put it in the ON condition.
*/

-- Q1: List every month of 2014.
select d::date from generate_series( date '01-01-2014',date '01-12-2014', interval '1 month') as d;

-- Q2: Show every day of January 2014 with its sales,
--     using 0 for days without sales.

SELECT d::date AS sales_date , COALESCE(SUM(s.sales),0) as sales FROM generate_series( date '2014-01-01', date '2014-01-31',interval '1 day') AS d
LEFT JOIN storesales AS s
ON d::date = s.order_date::DATE
GROUP BY d
ORDER BY d;

-- Q3: Count the days in January 2014 with no sales.

SELECT COUNT(*) AS days_without_sales FROM generate_series( date '2014-01-01', date '2014-01-31',interval '1 day') AS d
LEFT JOIN storesales AS s
ON d::date = s.order_date::DATE
WHERE s.sales IS NULL;


-- Q4: Show every month from the first to the last order
--     date with sales, using 0 where missing.

SELECT d::date AS month_start,COALESCE(SUM(sales),0) as total_Sales
FROM generate_series(DATE '2011-01-01',
                     DATE '2014-12-31',
                     INTERVAL '1 month') AS d
LEFT JOIN storesales AS s
ON d::date= DATE_TRUNC('month' ,s.order_date::DATE)
group by d
order by d;
					 
-- Q5: For South region, show every month of 2011 with
--     its number of orders, including 0.
SELECT d::date as as_month, COUNT(DISTINCT s.order_id ) as number_of_order FROM generate_series(date '2011-01-01',date '2011-12-31',interval '1 month') as d 
LEFT JOIN storesales AS s
ON d::date= DATE_TRUNC('Month',s.order_date::DATE )
AND s.region = 'South'
GROUP BY d
ORDER BY d;






