-- ============================================
-- Project : Retail SQL Analytics
-- Group   : DML (Data Manipulation Language)
-- Lesson  : 3 - DELETE
-- Platform: PostgreSQL 19 (pgAdmin 4)
-- Database: retail
-- Tables  : product_returns (original),
--           product_returns_backup (practice copy)
-- ============================================


-- ===== Setup: backup copy =====

-- Q1: Create product_returns_backup as a full copy of product_returns.
--     Count its rows (name the result backup_rows).

 CREATE TABLE Product_returns_backup AS
SELECT * FROM Product_returns; 
SELECT COUNT (*) FROM product_returns_backup;

-- ===== Table: product_returns_backup =====

-- Q2: Delete return 5 from the backup.
-- Check before (SELECT first):

SELECT * FROM product_returns_backup;
DELETE FROM product_returns_backup
WHERE return_id = 5;
-- Delete:Query returned successfully in 304 msec.


-- Q3: Delete the rows where return_reason is 'Not Required'.

DELETE FROM product_returns_backup
WHERE return_reason ='Not Required';

-- Q4: Delete the rows where refund_amount is above 200
--     AND approved_by is empty.
--     Count the rows left.

DELETE FROM product_returnS_backup
WHERE refund_amount > 200
AND approved_by IS NULL;

SELECT COUNT (*) FROM product_returns_backup;


-- Q5: Delete ALL rows from the backup (no WHERE) and count the rows.
--     Then restore all rows from product_returns (INSERT ... SELECT)
--     and count again.
TRUNCATE TABLE product_returns_backup;
SELECT COUNT (*) FROM product_returns_backup;

INSERT INTO product_returns_backup
SELECT * FROM product_returns;
SELECT COUNT (*) FROM product_returns_backup;
-- Q6: Drop the backup safely (it must not fail if it is missing).
DROP TABLE IF EXISTS product_returns_backup;

