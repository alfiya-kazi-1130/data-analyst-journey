-- == Lesson  : 1 - CREATE TABLE, ALTER TABLE, Constraints===
-- Project : Retail SQL Analytics
-- Group   : DDL (Data Definition Language)
-- Lesson  : 1 - CREATE TABLE, ALTER TABLE, Constraints
-- Database: retail
-- Tables  : storesales (main), product_returns, store_managers
-- ============================================-- 

--Create the table product_returns with return_id (whole number, primary key), order_id (text, not empty), return_date (date), refund_amount (decimal), reason (text).
CREATE TABLE Product_returns(
	return_id INT PRIMARY KEY , order_id TEXT NOT NULL,return_date DATE, Refund_amount DECIMAL,reason TEXT);

--Add a column approved_by (text) to product_returns.
ALTER TABLE product_returns
ADD COLUMN approved_by TEXT;

--Rename the column reason to return_reason.
ALTER TABLE product_returns
RENAME COLUMN reason TO return_reason;

--Add a column return_status (text) to product_returns, then remove it again. (Hint: ALTER has a form that removes a column.)

ALTER TABLE product_returns
ADD COLUMN return_status TEXT;
ALTER TABLE product_returns
DROP COLUMN return_status;

SELECT * from product_returns;



