-- ============================================
-- Project : Retail SQL Analytics
-- Group   : DQL (Data Query Language)
-- Lesson  : 1 - SELECT, LIMIT, COUNT, DISTINCT, AS
-- Platform: PostgreSQL 19 (pgAdmin 4)
-- Database: retail
-- Tables  : storesales
-- ============================================


-- Q1: Show all columns for the first 5 rows of storesales.
SELECT * FROM storesales
LIMIT 5;

-- Q2: Show customer_name and city for the first 10 rows.
SELECT customer_name, city FROM storesales
LIMIT 10;

-- Q3: Show order_id, order_date, sales, and profit for the first 15 rows.
SELECT order_id, order_date,sales,profit FROM storesales LIMIT 15;

-- Q4: Count all rows in storesales. Name the result total_rows.
SELECT COUNT(*) AS total_rows FROM storesales; 

-- Q5: Count the unique orders (different order_id values).
--     Name the result total_orders.
SELECT COUNT(DISTINCT order_id) AS total_orders FROM storesales;

-- Q6: Count the unique customers (different customer_id values).
--     Name the result total_customers.

SELECT COUNT(DISTINCT customer_id) AS total_customers FROM storesales;