-- Project : 60-Day Retail Data Analyst Bootcamp
-- Group   : DQL
-- Lesson  : L2 - IN and NOT IN subqueries
-- Platform: PostgreSQL 19 (pgAdmin)
-- Database: retail
-- Tables  : storesales, pq_returns

/*
DEFINITION: IN checks if a value is in the LIST returned by a
            subquery. NOT IN checks it is not in the list.
SYNTAX    : WHERE col IN (SELECT col FROM other_table);
EXAMPLE   : returned orders: A1, A3
            order_id IN (...)      -> A1, A3
            order_id NOT IN (...)  -> all other orders
RETAIL USE: returned orders, customers who bought a category.
MISTAKE   : NOT IN gives NO rows if the list contains a NULL.
*/

-- Q1: Count distinct orders that were returned (use IN).
SELECT COUNT(DISTINCT order_id) FROM storesales 
WHERE order_id IN ( SELECT order_id FROM pq_returns);

-- Q2: Show total sales of orders that were NOT returned.
SELECT  SUM(sales) FROM storesales
WHERE order_id NOT IN  (SELECT order_id FROM pq_returns);


-- Q3: Count customers who bought Technology and also
--     Furniture.
 SELECT COUNT(DISTINCT customer_id) AS Who_bought_tech_fur FROM storesales 
 WHERE category ='Technology' AND customer_id in (SELECT customer_id  FROM storesales where category = 'Furniture');

 
-- Q4: Count customers who bought Furniture but never
--     Technology.
SELECT COUNT(DISTINCT customer_id) AS Who_bought_tech_fur FROM storesales 
 WHERE category ='Furniture' AND customer_id NOT IN  (SELECT customer_id  FROM storesales where category = 'Technology');

-- Q5: Show sales by sub_category for customers who have
--     returned at least one order.

SELECT Sub_category ,SUM(sales) FROM storesales 
WHERE customer_id in (SELECT customer_id FROM storesales WHERE order_id IN (SELECT order_id FROM pq_returns))
GROUP BY sub_Category;
