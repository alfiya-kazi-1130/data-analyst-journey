-- Project : 60-Day Retail Data Analyst Bootcamp
-- Group   : DQL
-- Lesson  : L4 - EXISTS and NOT EXISTS
-- Platform: PostgreSQL 19 (pgAdmin)
-- Database: retail
-- Tables  : storesales, pq_returns, region_targets

/*
DEFINITION: EXISTS is true if the subquery finds at least
            one row. The subquery uses the outer row.
SYNTAX    : SELECT ... FROM a
            WHERE EXISTS (SELECT 1 FROM b WHERE b.id = a.id);
EXAMPLE   : for each order, is there a return with the same id?
            yes -> keep with EXISTS, drop with NOT EXISTS
RETAIL USE: which orders or regions have, or lack, something?
MISTAKE   : forgetting the link (b.id = a.id). Then every row
            passes if b has any row.
*/

-- Q1: Count distinct returned orders using EXISTS.
SELECT COUNT( DISTINCT s.order_id) FROM storesales AS s
WHERE EXISTS(select order_id from pq_returns as r
where  s.order_id = r.order_id);

-- Q2: Count distinct orders with no return using
--     NOT EXISTS.
SELECT COUNT( DISTINCT s.order_id) FROM storesales AS s
WHERE NOT EXISTS(select order_id from pq_returns as r
where  s.order_id = r.order_id);

-- Q3: Show target regions that have no sales.

SELECT r.region as target_region FROM region_targets as r
where not exists (select 1 FROM storesales as s 
where r.region = s.region );

-- Q4: Count customers who have never returned an order.
SELECT COUNT(DISTINCT s.customer_id) AS never_returned
FROM storesales AS s
WHERE NOT EXISTS (
    SELECT 1
    FROM storesales AS s2               -- all orders again
    JOIN pq_returns AS p
      ON p.order_id = s2.order_id       -- keep only returned ones
    WHERE s2.customer_id = s.customer_id   -- of the SAME customer
);


-- Q5: Show 15 customer_ids who bought Furniture but
--     never Technology, using NOT EXISTS.

SELECT DISTINCT s.customer_id AS furniture_only
FROM storesales AS s
WHERE s.category = 'Furniture'
  AND NOT EXISTS (
      SELECT 1
      FROM storesales AS s2
      WHERE s2.category = 'Technology'
        AND s2.customer_id = s.customer_id
  )
ORDER BY furniture_only
LIMIT 15;





