-- Project : 60-Day Retail Data Analyst Bootcamp
-- Group   : DQL
-- Lesson  : L3 - Subquery in FROM
-- Platform: PostgreSQL 19 (pgAdmin)
-- Database: retail
-- Tables  : storesales

/*
DEFINITION: A subquery in FROM works like a temporary table.
            It needs a name (alias).
SYNTAX    : SELECT ... FROM (SELECT ...) AS name;
EXAMPLE   : inner query: total sales per order
            outer query: average of those totals
RETAIL USE: average order value, customer tiers.
MISTAKE   : AVG(sales) is the average LINE, not the average ORDER.
*/

-- Q1: Show the average order value (total per order,
--     then average).
 SELECT AVG (order_value) FROM (SELECT order_id,SUM(sales)  AS order_value FROM storesales
 GROUP BY order_id) ;


-- Q2: Show the average total sales per customer.
 SELECT AVG (order_value) FROM (SELECT customer_id,SUM(sales)  AS order_value FROM storesales
 GROUP BY customer_id) ;


-- Q3: How many orders are above the average order value?

SELECT COUNT(*) AS above_avg FROM (SELECT order_id, SUM(sales) AS order_value FROM storesales
group by order_id) as t
WHERE order_value > 458.61;


-- Q4: How many customers placed 1-3, 4-7 and 8+ orders?
SELECT CASE
           WHEN orders <= 3 THEN '1-3'
           WHEN orders <= 7 THEN '4-7'
           ELSE '8+'
       END AS order_group,
       COUNT(*) AS customers
FROM (
    SELECT customer_id,
           COUNT(DISTINCT order_id) AS orders
    FROM storesales
    GROUP BY customer_id
) AS t
GROUP BY order_group
ORDER BY order_group;


-- Q5: Show the best-selling month for the whole data
--     using a subquery of monthly totals.
SELECT month, total_sales
FROM (
    SELECT EXTRACT(month FROM order_date::date) AS month,
           SUM(sales) AS total_sales
    FROM storesales
    GROUP BY month
) AS t
ORDER BY total_sales DESC
LIMIT 1;

