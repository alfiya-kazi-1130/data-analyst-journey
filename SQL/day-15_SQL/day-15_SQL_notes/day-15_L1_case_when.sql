-- Project : 60-Day Retail Data Analyst Bootcamp
-- Group   : DQL
-- Lesson  : L1 - CASE WHEN in depth
-- Platform: PostgreSQL 19 (pgAdmin)
-- Database: retail
-- Tables  : storesales

-- Q1: Show order_id, sales, profit and a label 'Loss',
--     'Break-even' or 'Profit'. First 15 rows.
select order_id, sales, profit ,
case 
	when profit> 0 then 'Profit'
	when profit < 0 then 'Loss'
	else 'Break-even'
end as label from storesales 
limit 15;

-- Q2: Label each line 'High' (sales >= 1000), 'Medium'
--     (sales >= 200) or 'Low'. First 15 rows.
select sales,
	CASE
		when sales >= 1000 then 'High'
		when sales >= 200 then 'Medium'
		else 'Low'
	end as label
from storesales 
limit 15;


-- Q3: Label each line 'Loss with discount', 'Loss without
--     discount' or 'No loss'. First 15 rows.
select order_id, profit, discount,
	case
		when profit <0 and discount >0 then  'Loss with discount'
		when profit<0 and discount =0 then 'Loss without discount'
		else 'No loss'
	end as label
from storesales
limit 15;

-- Q4: Show each line's ship_mode and a delivery_type:
--     'Fast' for 'Same Day' or 'First Class', else
--     'Regular'. First 15 rows.
select ship_mode, 
	case
		when ship_mode in ('Same Day', 'First Class') then 'Fast'
		else 'Regular'
	end as delivery_type
from storesales 
limit 15;

-- Q5: Show loss-making lines with a severity: 'Severe'
--     (profit < -500), 'Moderate' (profit < -100) or
--     'Small'. Worst first, first 15 rows.
select order_id, profit,
    case
        when profit < -500 then 'Severe'
        when profit < -100 then 'Moderate'
        else 'Small'
    end as loss_severity
from storesales
where profit < 0
order by profit asc
limit 15;


