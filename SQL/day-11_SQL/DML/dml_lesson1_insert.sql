-- ============================================
-- Project : Retail SQL Analytics
-- Group   : DML (Data Manipulation Language)
-- Lesson  : 1 - INSERT
-- Platform: PostgreSQL 19 (pgAdmin 4)
-- Database: retail
-- Tables  : product_returns, store_managers
-- ============================================

--Q1:Insert one return: return_id 1, order_id CA-2013-152156, return date 10 January 2014, refund amount 120.50, reason Damaged. (Check the exact name of the reason column. You renamed it.)

select * FROM Product_returns; 
INSERT INTO product_returns(return_id,order_id,return_date,refund_amount,return_reason) 
	VALUES (1,'CA-2013-152156','2014-01-19',120.50,'Damaged');

--Q2: Run a SELECT on storesales to find 3 other order_id values. Then insert 3 rows in one query, with return_id 2, 3, 4 and your own dates, amounts, and reasons.


INSERT INTO Product_returns(return_id,order_id,return_date,refund_amount,return_reason)
	VALUES (2,'CA-2013-152156','2013-02-14',230.09,'Missing product'),
		(3,'CA-2013-138688','2013-03-10',230.09,'Missing product'),
		(4,'US-2012-108966','2012-04-12',210.10,'Not Required');

--Q3: Insert a row with only return_id 5 and order_id. Which columns become empty?

INSERT INTO product_returns(return_id,order_id)
	VALUES(5,'US-2012-108966');

--except return_id and order_id all other columns value in that row were empty

SELECT * FROM Product_returns;

--Q4: Insert return_id 1 again. Read the error and write in a -- comment what it means.

INSERT INTO product_returns(return_id,order_id,return_date,refund_amount,return_reason)
VALUES(1,'CA-2014-152156','10-09-2014',220.50,'Damaged');

--OUTPUT SQL state: 23505
--Detail: Key (return_id)=(1) already exists.

--Q5: In store_managers, insert a manager with monthly_target -500. Read the error and name the rule that stopped it. Then insert one correct manager.

SELECT * FROM store_managers;

INSERT INTO store_managers( manager_id,manager_name,monthly_target)
	VALUES(1,'akash',-500);

--output ERROR:  new row for relation "store_managers" violates check constraint "store_managers_monthly_target_check"
--Failing row contains (1, akash, -500). 

INSERT INTO store_managers( manager_id,manager_name,monthly_target)
	VALUES(1,'akash',500);
	


