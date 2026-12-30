-- Project : 60-Day Retail Data Analyst Bootcamp
-- Group   : DQL
-- Lesson  : L2 - CASE with GROUP BY
-- Platform: PostgreSQL 19 (pgAdmin)
-- Database: retail
-- Tables  : storesales

-- Q1: Count the lines for 'Loss', 'Break-even' and
--     'Profit'.
select  
	case
		when profit> 0 then 'Profit'
		when profit< 0 then 'Loss'
		else  'Break-even'
	end status , count(*) as total_lines
from storesales 
group by status;


-- Q2: Show total sales and profit for each discount band:
--     'None' (0), 'Low' (up to 0.2), 'High' (above 0.2).
select sum(sales) ,sum(profit),
	case
		when discount = 0 then 'None'
		when discount <= 0.2 then 'Low'
		when discount> 0.2 then 'High'
	end as discount_band
from storesales
group by discount_band;


-- Q3: Show line count and total quantity for 'Bulk'
--     (quantity >= 5) and 'Regular' lines.
select 
    case
	   when quantity >= 5 then 'Bulk'
	   else 'Regular'
   end as quantity_type, count(*) as line_count, sum(quantity) as total_quantity
from storesales
group by quantity_type;

-- Q4: Group states into 'Key' (California, New York,
--     Texas) and 'Other'. Show total sales and profit.
select
	case
		when state in ('California', 'New York','Texas') then 'Key'
		else 'Other'
	end as state_type ,sum(sales) as total_sales, sum(profit)  as total_profit
from storesales
group by state_type;


-- Q5: Show each region's line count for each discount
--     band from Q2.

select region,
	case
		when discount = 0 then 'None'
		when discount <= 0.2 then 'Low'
		when discount> 0.2 then 'High'
	end as discount_band, count(*) as line_count
from storesales
group by region,discount_band;


