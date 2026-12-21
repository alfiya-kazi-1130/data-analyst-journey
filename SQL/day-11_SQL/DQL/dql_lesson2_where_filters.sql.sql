
-- ============================================
-- Project : Retail SQL Analytics
-- Group   : DQL (Data Query Language)
-- Lesson  : 2 - WHERE filters
-- Platform: PostgreSQL 19 (pgAdmin 4)
-- Database: retail
-- Tables  : storesales
-- ============================================


-- Q1: Show the different values of region (check the spelling).
SELECT DISTINCT REGION FROM storesales;

-- Q2: Show order_id, customer_name, and sales for the West region.
--     First 10 rows only.
SELECT order_id, customer_name,sales FROM storesales
WHERE region = 'West'
LIMIT 10;

-- Q3: Count the sales lines in the 'Technology' category with no discount.
--     Name the result tech_no_discount.
SELECT count (sales) AS tech_no_discount FROM storesales
WHERE category = 'Technology'
AND discount =0 ;


-- Q4: Count the loss-making sales lines (profit below 0).
--     Name the result loss_lines.

 SELECT COUNT(sales) AS loss_lines FROM storesales
 WHERE profit < 0;


-- Q5: Count the sales lines shipped by 'First Class' or 'Same Day'.
--     Use IN. Name the result fast_ship_lines.

SELECT COUNT(sales) AS fast_ship_lines FROM storesales
WHERE ship_mode in ('First Class' , 'Same Day');

-- Q6: Count the sales lines with sales between 100 and 500
--     AND quantity of 3 or more. Name the result mid_sales_lines.

SELECT count(sales) AS mid_sales_lines FROM storesales
WHERE sales BETWEEN 100 AND 500
AND quantity >=3;

-- Q7: Show customer_name and city for customers whose name starts with 'A'.
--     First 10 rows only.

SELECT customer_name,city FROM storesales
WHERE customer_name LIKE 'A%'
LIMIT 10;


