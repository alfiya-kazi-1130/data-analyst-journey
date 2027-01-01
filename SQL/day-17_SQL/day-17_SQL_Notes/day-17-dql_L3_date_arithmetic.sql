-- Project : 60-Day Retail Data Analyst Bootcamp
-- Group   : DQL
-- Lesson  : L3 - Date arithmetic
-- Platform: PostgreSQL 19 (pgAdmin)
-- Database: retail
-- Tables  : storesales

/*
DEFINITION: Date arithmetic finds the gap between dates, or adds
            and subtracts time.
SYNTAX    : later_date - earlier_date
            date +/- INTERVAL '1 month'
EXAMPLE   : date '2026-12-31' - date '2026-12-25'      -> 6
            date '2026-12-25' + 7                      -> 2027-01-01
            date '2026-12-31' - interval '1 month'     -> 2026-11-30
RETAIL USE: delivery time, last 90 days, gap between orders.
MISTAKE   : writing earlier - later gives a negative number.
*/

-- Q1: Show order_id, order_date, ship_date and
--     days_to_ship. First 15 rows.

SELECT order_id, order_date, ship_Date , ship_date::DATE - order_date::DATE AS days_to_ship FROM storesales 
LIMIT 15;

-- Q2: Show average days_to_ship for each ship_mode.

SELECT ROUND(AVG ( ship_date::DATE - order_date::DATE),2) AS average_days_to_ship , ship_mode FROM storesales 
GROUP BY ship_mode ;

-- Q3: Show distinct orders that took more than 5 days
--     to ship, slowest first. First 15 rows.

SELECT DISTINCT order_id , ship_date::DATE - order_date::DATE  AS orders_days_to_ship FROM storesales 
WHERE ship_date::DATE - order_date::DATE > 5
ORDER BY orders_days_to_ship DESC
LIMIT 15;

-- Q4: Show sales of the last 90 days of the data (count
--     back from the latest order_date).

SELECT SUM(sales) AS last_90days FROM storesales 
WHERE order_date::DATE > (SELECT MAX(order_date::date) -90 FROM storesales)
;

-- Q5: For each customer_id, show first order date, last
--     order date and the days between. Top 15 by days.
SELECT customer_id, MIN(order_date::DATE) AS first_order, MAX(order_date::DATE) AS last_date ,MAX(order_date::DATE) -MIN(order_date::DATE) AS days_between FROM storesales
GROUP BY customer_id
ORDER BY days_between DESC
LIMIT 15;

