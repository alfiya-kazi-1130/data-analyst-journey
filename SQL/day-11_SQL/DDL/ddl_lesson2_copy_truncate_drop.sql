
-- ===== Lesson 2: Copy, TRUNCATE, DROP =====
-- Group   : DDL (Data Definition Language)
-- Lesson  : 2 - Copy table, TRUNCATE, DROP
-- Tables  : storesales (source), practice_sales (sandbox)

--Create a sandbox table practice_sales with the first 100 rows of storesales.

--CREATE TABLE practice_sales AS
--SELECT * FROM storesales
--LIMIT 100;(this syntax run in retail database)

--Count the rows in practice_sales and name the result sandbox_rows.
SELECT COUNT (*)
 AS sandbox_rows 
 FROM practice_Sales;

 --Empty practice_sales (rows only, keep the table), then count the rows again.
 TRUNCATE TABLE practice_sales;
 SELECT COUNT (*) AS sandbox_rows 
 FROM practice_Sales;

 --Remove practice_sales safely, so it does not fail if it is missing.
 DROP TABLE IF EXISTS practice_sales;

 --Run the drop line one more time. What does pgAdmin show? (A notice, not an error, means you did it right.)
 DROP TABLE IF EXISTS practice_sales;
