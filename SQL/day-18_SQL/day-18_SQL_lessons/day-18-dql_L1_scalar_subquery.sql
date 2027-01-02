-- Project : 60-Day Retail Data Analyst Bootcamp
-- Group   : DQL
-- Lesson  : L1 - Scalar subquery
-- Platform: PostgreSQL 19 (pgAdmin)
-- Database: retail
-- Tables  : storesales

/*
DEFINITION: A subquery is a query inside another query.
            A scalar subquery returns ONE value.
SYNTAX    : SELECT ... FROM t
            WHERE col > (SELECT AVG(col) FROM t);
EXAMPLE   : sales are 100, 200, 600. Average = 300.
            WHERE sales > (SELECT AVG(sales) ...)  -> 600
RETAIL USE: compare each sale with the average or the maximum.
MISTAKE   : writing WHERE sales > AVG(sales) gives an error.
*/

-- Q1: Show order_id and sales of lines above the average
--     line sales. Top 15 by sales.

SELECT order_id, sales FROM storesales
WHERE sales> (SELECT AVG(sales) FROM storesales)
ORDER BY sales DESC
LIMIT 15;

-- Q2: How many lines have sales above the average?
SELECT COUNT(sales) AS sales_line_above_avg FROM storesales 
WHERE sales >( SELECT AVG(sales) FROM storesales);


-- Q3: Show the line(s) with the highest sales.
SELECT order_id,sales AS highest_Sales FROM storesales
WHERE sales = (SELECT MAX(sales) FROM storesales);

-- Q4: For each category, show total sales and its
--     percentage of all sales (subquery in SELECT).

SELECT category, SUM(sales) AS region_sales,ROUND(100.0* sum(sales) /(SELECT SUM(sales)  FROM storesales ),2) AS percentage  FROM storesales
GROUP BY category;

-- Q5: Show orders placed on the latest order_date.
--     (order_date is text: use ::date)

SELECT DISTINCT order_id,order_date::DATE FROM storesales
WHERE order_date::DATE = (SELECT MAX(order_date::DATE) from storesales)
ORDER By order_id;
