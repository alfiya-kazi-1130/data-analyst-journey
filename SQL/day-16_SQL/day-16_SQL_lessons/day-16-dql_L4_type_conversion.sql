-- Project : 60-Day Retail Data Analyst Bootcamp
-- Group   : DQL
-- Lesson  : L4 - Type conversion
-- Platform: PostgreSQL 19 (pgAdmin)
-- Database: retail
-- Tables  : storesales

-- Q1: Show sales as numeric with 2 decimals and as an
--     integer. First 10 rows.
SELECT sales :: NUMERIC(10,2) AS numeric_sales, CAST(sales AS INTEGER) AS integer_sales FROM storesales
LIMIT 10;

-- Q2: Show postal_code as 5-character text, adding a
--     leading zero where needed. First 10 rows.

SELECT LPAD(postal_code:: TEXT ,5,'0') AS postal_code FROM storesales
LIMIT 10;

-- Q3: Show order_id, order_date and ship_date as dates,
--     with the days taken to ship. First 10 rows.
SELECT order_id, order_date::DATE ,ship_date:: DATE ,  ship_date:: DATE-order_date :: DATE as days_taken FROM storesales 
LIMIT 10;

-- Q4: Show a text sentence such as
--     'Order CA-... has sales 261.96'. First 10 rows.
SELECT CONCAT( 'Order ',order_id ,' has sales ',sales)  AS Sales_sentence FROM storesales 
LIMIT 10;

-- Q5: Show loss percentage for each region using integer
--     counts. Make sure the result is not 0.
SELECT region,ROUND(100.0* COUNT(Profit::INTEGER ) FILTER (WHERE profit<0 ) / NULLIF(COUNT(Profit:: INTEGER ),0),2) AS percentage FROM storesales 
GROUP BY region;

