-- ============================================
-- Project : Retail SQL Analytics
-- Group   : DQL (Data Query Language)
-- Lesson  : 1 - Aggregate functions: COUNT, SUM, AVG, MIN, MAX
-- Platform: PostgreSQL (pgAdmin 4)
-- Database: retail
-- Tables  : storesales
-- ============================================


-- Q1: How many order lines are in the Technology category?
--     Name the result technology_lines.
SELECT * FROM storesales;

SELECT COUNT(*) AS technology_lines 
FROM storesales
WHERE category = 'Technology';

-- Q2: Show total sales and total profit for the Consumer segment.
--     Name them consumer_sales and consumer_profit (round to 2 decimals).

SELECT ROUND(SUM(sales),2) AS consumer_sales, ROUND(SUM(profit),2) AS consumer_profit FROM storesales
WHERE Segment = 'Consumer';


-- Q3: How many distinct customers ordered in 2014?
--     Name the result customers_2014.
--     Hint: WHERE order_date BETWEEN '2014-01-01' AND '2014-12-31'

SELECT COUNT(DISTINCT customer_id) As Customers_2014 FROM storesales
WHERE order_date like '%2014';

-- Q4: Show the largest single sale and the biggest loss (smallest profit).
--     Name them largest_sale and biggest_loss.

SELECT MAX(sales) AS largest_sale, MIN(profit) AS biggest_loss FROM storesales;


-- Q5: Show the average discount and the number of lines on rows with negative profit.
--     Name them avg_discount_loss and loss_lines (round the average to 4 decimals).

SELECT ROUND(AVG(discount),4) AS avg_discount_loss , COUNT(*) AS loss_lines FROM storesales
WHERE profit < 0;

