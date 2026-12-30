-- Project : 60-Day Retail Data Analyst Bootcamp
-- Group   : DQL
-- Lesson  : L3 - Conditional aggregation
-- Platform: PostgreSQL 19 (pgAdmin)
-- Database: retail
-- Tables  : storesales, pq_returns

-- Q1: In one row, show the number of loss lines and
--     profit lines.

select count(case when profit< 0 then 'loss' end) as loss_lines,
 count( case when profit> 0 then 'profit' end ) as profit_line from storesales;
 
-- Q2: For each category, show total lines, loss lines
--     and loss percentage (2 decimals).
select category,count(order_id) as total_lines , count(case when profit< 0 then 'loss' end) as loss_lines , 
Round(100.00*count(case when profit< 0 then 'loss' end)/count(order_id),2) as loss_percentage from storesales
group by category;


-- Q3: For each region, show sales with a discount and
--     sales without a discount.

select  region,sum(case when discount> 0 then sales end) as sales_with_discount, sum(case when discount=0 then sales end ) as sales_without_discount from storesales 
group by region;


-- Q4: For each region, show total orders and returned
--     orders using COUNT(DISTINCT CASE ...).
select s.region ,count(distinct s.order_id) as total_orders,count(distinct case when r.return_reason is not null then r.order_id end ) as returned_orders from storesales as s 
left join pq_returns as r 
ON r.order_id = s.order_id
GROUP BY region ;


-- Q5: For each sub_category, show total profit, total
--     loss (negative profits only) and net profit.
SELECT sub_category,
       COALESCE(SUM(CASE WHEN profit > 0 THEN profit END), 0) AS total_profit,
       COALESCE(SUM(CASE WHEN profit < 0 THEN profit END), 0) AS total_loss,
       SUM(profit) AS net_profit
FROM storesales
GROUP BY sub_category
ORDER BY net_profit;




