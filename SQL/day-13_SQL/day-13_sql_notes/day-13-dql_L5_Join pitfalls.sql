-- Project : 60-Day Retail Data Analyst Bootcamp
-- Group   : DQL
-- Lesson  : L5 - Join pitfalls
-- Platform: PostgreSQL 19 (pgAdmin)
-- Database: retail
-- Tables  : storesales, product_returns

-- Q1: Find order_ids that appear more than once in
--     product_returns.
SELECT order_id, COUNT(order_id) AS row_count FROM product_returns
GROUP BY order_id 
HAVING COUNT(order_id) > 1;

-- Q2: Join storesales directly to product_returns and
--     show total sales
SELECT SUM(s.sales) FROM storesales AS s
INNER JOIN product_returns AS p
ON p.order_id= s.order_id;

-- Q3: Show the correct total sales of returned orders,
--     counting each sales line only once.

SELECT sum(s.sales) AS total_sales FROM storesales AS s
INNER JOIN (select distinct order_id from product_returns) AS p
ON p.order_id= s.order_id;



-- Q4: In product_returns alone, show total
--     refund_amount for each order_id.
SELECT order_id ,SUM(refund_amount) AS total_refund_amount FROM product_returns
GROUP BY order_id;

-- Q5: Show each returned order_id with its total sales
--     and total refund, without double counting.
--     (Total each table by order_id first, then join.)

SELECT s.order_id, s.total_sales, r.total_refund
FROM (
    SELECT order_id, SUM(sales) AS total_sales
    FROM storesales
    GROUP BY order_id) AS s
INNER JOIN (
    SELECT order_id, SUM(refund_amount) AS total_refund
    FROM product_returns
    GROUP BY order_id) AS r
    ON s.order_id = r.order_id;
