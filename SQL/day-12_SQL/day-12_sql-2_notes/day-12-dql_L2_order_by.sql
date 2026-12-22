-- ============================================
-- Project : Retail SQL Analytics
-- Group   : DQL (Data Query Language)
-- Lesson  : 2 - ORDER BY and Top-N
-- Journey : Day 12 (SQL Day 2)
-- Platform: PostgreSQL 19 (pgAdmin 4)
-- Database: retail
-- Tables  : storesales
-- ============================================


-- Q1: Show order_id, customer_name, and sales for the 10 largest
--     sales lines (largest first).

SELECT order_id , customer_name ,sales FROM storesales
ORDER BY sales DESC
LIMIT 10;

-- Q2: Show order_id, product_name, and profit for the 10 biggest
--     losses (the most negative profit first).

SELECT order_id,product_name,profit FROM storesales
ORDER BY profit ASC
LIMIT 10;

-- Q3: Show product_name and sales for the 5 largest sales lines in the
--     'Technology' category that have no discount.

SELECT product_name,sales FROM storesales
WHERE category ='Technology' AND (discount = 0 OR discount IS NULL)
ORDER BY Sales DESC
LIMIT 5;

-- Q4: Show the first 10 different customer names in A to Z order.

SELECT  DISTINCT customer_name FROM storesales
ORDER BY customer_name ASC
LIMIT 10;

-- Q5: For the 'Consumer' segment, show region and sales, sorted by
--     region A to Z, then by sales largest first. First 15 rows.

SELECT region,sales FROM storesales
WHERE segment = 'Consumer'
ORDER BY region ASC ,sales DESC
LIMIT 15;

-- Q6: Show order_id and order_date for the 5 earliest orders.
--     (Sort by the real date, not by the text.)

SELECT order_id,order_date FROM storesales
ORDER BY TO_DATE (order_date,'DD-MM-YYYY' )
LIMIT 5;

