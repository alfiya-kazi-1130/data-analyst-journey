-- Project : 60-Day Retail Data Analyst Bootcamp
-- Group   : DQL
-- Lesson  : L4 - Text functions
-- Platform: PostgreSQL 19 (pgAdmin)
-- Database: retail
-- Tables  : storesales

/*
DEFINITION: Text functions clean, cut, search or join text.
EXAMPLE   : trim('  chair ')                       -> chair
            upper('chair')                         -> CHAIR
            initcap('office chair')                -> Office Chair
            length('chair')                        -> 5
            left('CA-2013', 2)                     -> CA
            split_part('CA-2013-15', '-', 2)       -> 2013
            replace('A-1', '-', '/')               -> A/1
            concat('Pune', ', ', 'India')          -> Pune, India
            'Office Chair' ilike '%chair%'         -> true
RETAIL USE: clean customer names and search product names.
MISTAKE   : LIKE cares about capital letters; ILIKE does not.
*/

-- Q1: Show distinct customer_name, in capitals, with its
--     length. First 15 rows.

SELECT DISTINCT upper( customer_name) AS customer_name, length( customer_name) AS length FROM storesales
LIMIT 15;

-- Q2: Show each customer's first name and last part of
--     the name. First 15 distinct rows.

SELECT DISTINCT split_part(customer_name ,' ', 1) AS first_name,  split_part(customer_name ,' ', -1) AS last_name FROM storesales 
ORDER BY first_name ASC 
LIMIT 15 ;

-- Q3: Take the year out of order_id and count distinct
--     orders for each year.


SELECT split_part(order_id,'-',2) AS year , COUNT(DISTINCT order_id) AS orders FROM storesales
GROUP BY year
ORDER BY year;

-- Q4: Show a label like 'Henderson, Kentucky' from city
--     and state. First 15 distinct rows.

SELECT DISTINCT CONCAT(city,', ', state) AS city_and_state FROM storesales
ORDER BY city_and_state
LIMIT 15;

-- Q5: Find distinct product names containing 'chair',
--     in any letter case.

SELECT  DISTINCT product_name FROM storesales
WHERE  product_name ilike '%chair%';

-- Q6: Clean the text '   office CHAIR   ' with TRIM and
--     INITCAP. Show the length before and after TRIM.

SELECT initcap(TRIM('   office CHAIR   ')) , length (initcap(TRIM('   office CHAIR   '))), length('   office CHAIR   ') ;



