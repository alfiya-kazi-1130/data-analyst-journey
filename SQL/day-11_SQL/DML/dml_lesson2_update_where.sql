-- ============================================
-- Project : Retail SQL Analytics
-- Group   : DML (Data Manipulation Language)
-- Lesson  : 2 - UPDATE and WHERE
-- Platform: PostgreSQL 19 (pgAdmin 4)
-- Database: retail
-- Tables  : product_returns, store_managers
-- ============================================


-- ===== Table: product_returns =====

-- Q1: Set approved_by to 'Priya' for return 1
-- Check before:

SELECT * FROM product_returns;
-- Update:
 UPDATE product_returns
 SET approved_by = 'Priya'
 WHERE return_id = 1;
 
-- Q2: Change the refund_amount of return 2 to 250.
  UPDATE product_returns
  SET refund_amount = 250
  WHERE return_id = 2;

-- Q3: Change the reason of return 3 to 'Wrong item' and set its
--     approved_by to 'Priya' (one query).
 UPDATE product_returns
  SET return_reason = 'Wrong item',
  	  approved_by = 'priya'
  WHERE return_id = 3;


-- Q4: Fix the dates (a return cannot come before the order).
--     Return 2 -> '2013-11-20'
--     Return 3 -> '2013-06-25'
	UPDATE product_returns
	SET return_date = '2013-11-20'
    WHERE return_id = 2;

	UPDATE product_returns
	SET return_date = '2013-06-25'
    WHERE return_id = 3;

-- Check: all rows after the updates


-- ===== Table: store_managers =====


-- Q5: Raise monthly_target of manager 1 by 10%.

  SELECT * FROM store_managers;
  UPDATE store_managers
  SET monthly_target =monthly_target*1.10
  WHERE manager_id = 1;
  
-- Check: all rows after the update



