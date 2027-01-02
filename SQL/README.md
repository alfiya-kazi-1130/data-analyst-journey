# SQL for Retail Analytics

PostgreSQL 19 · pgAdmin 4 · Superstore sales data (9,994 order lines)

| Day | Topic | Notes |
|---|---|---|
| 11 (SQL Day 1) | Database setup, DDL, DML, SELECT and WHERE | [Day 11 notes](daily-notes/day-11_sql-ddl-dml-dql.md) |

Query files are grouped by SQL command type: `DDL/`, `DML/`, `DQL/`. Screenshots of results are in `screenshots/`.

# Retail SQL Analytics: Day 1 (Database Setup, DDL, DML, Basic Querying)

**Platform:** PostgreSQL 19 · pgAdmin 4
**Dataset:** Superstore retail sales (`storesales`), 9,994 order lines

---

## 1. Business Problem / Objective

Retail sales data was analysed in Excel only. Excel is slow on large files, hard to share, and easy to break. The objective of Day 1 was to move the data into a relational database and build the foundation an analyst needs to work on it safely:

- Load the sales data into a PostgreSQL database without losing or corrupting rows.
- Design and maintain tables (structure and rules).
- Add, correct, and remove records without damaging the main data.
- Answer first business questions with SQL.

## 2. Tools & Queries Used

| Group | Commands practised |
|---|---|
| **DDL** (structure) | `CREATE TABLE`, `ALTER TABLE` (`ADD`, `RENAME`, `DROP COLUMN`), `CREATE TABLE ... AS SELECT`, `TRUNCATE`, `DROP TABLE IF EXISTS` |
| **Constraints** | `PRIMARY KEY`, `NOT NULL`, `CHECK` |
| **DML** (data) | `INSERT` (single row, multi-row, partial row), `INSERT ... SELECT`, `UPDATE ... SET ... WHERE`, `DELETE ... WHERE` |
| **DQL** (reading) | `SELECT`, `LIMIT`, `COUNT`, `COUNT(DISTINCT)`, `AS`, `SELECT DISTINCT` |
| **Filtering** | `WHERE` with `AND`, `OR`, `IN`, `BETWEEN`, `LIKE`, `IS NULL` |

## 3. Methodology & Key Steps

### Step 1: Load the data
- Created the database `retail` and the table `storesales` (21 columns).
- The first CSV import failed three times. Each error was read from the pgAdmin process log and fixed:

| Error | Cause | Fix |
|---|---|---|
| `missing data for column "profit_margin"` | Table had 26 columns, CSV had 21 (Excel helper columns) | Rebuilt the table to match the CSV |
| `column "profit_margin" ... does not exist` | Import dialog kept the old column list | Reopened the import with the new column list |
| `invalid byte sequence for encoding "UTF8": 0xa0` | Excel saved the CSV as Windows-1252 | Imported with `WIN1252` encoding |

- Result: **9,994 rows** loaded.
- Known limitation: order and ship dates are loaded as `TEXT` (`dd-mm-yyyy`). Conversion to `DATE` is planned.

### Step 2: DDL (structure)
- Built two practice tables next to `storesales`:
  - `product_returns` (primary key, `NOT NULL` on `order_id`)
  - `store_managers` (primary key, `CHECK (monthly_target >= 0)`)
- Used `ALTER TABLE` to add, rename, and drop columns.
- Created a 100-row sandbox copy of `storesales`, emptied it with `TRUNCATE` (**100 → 0 rows**), and removed it with `DROP TABLE IF EXISTS` (a second run gave a notice, not an error).

### Step 3: DML (data)
- Inserted returns as one row, as several rows in one query, and as a partial row (unfilled columns became `NULL`).
- Tested the rules on purpose:
  - A duplicate `return_id` was rejected by the primary key (SQL state `23505`).
  - A target of `-500` was rejected by the `CHECK` constraint.
- Updated records with `WHERE`, including a calculated update (`monthly_target * 1.10`: **500 → 550**).
- **Data-quality fix:** three returns had a return date before the order date. They were corrected so every return comes after its order (and after shipping).
- Standardised text values (`Priya`) so one person is not stored in two spellings.
- Practised `DELETE` on a **backup copy**, never on the original. Used `AND` with `IS NULL` (not `= NULL`, which never matches) and restored the table from the source with `INSERT ... SELECT`.

### Step 4: DQL (first business questions)
- Counted lines, orders, and customers.
- Filtered the sales table by region, category, discount, profit, ship mode, sales range, quantity, and customer-name pattern.

## 4. Quantified Findings

All numbers come from `storesales` (9,994 order lines).

| Measure | Result |
|---|---|
| Order lines | **9,994** |
| Unique orders | **5,009** |
| Unique customers | **793** |
| Order lines per order | **~2.0** |
| Orders per customer | **~6.3** |
| Regions | 4 (South, West, East, Central) |
| West region lines | **3,203** (32.0% of all lines) |
| Loss-making lines (profit < 0) | **1,871** (18.7%) |
| Lines shipped First Class or Same Day | **2,081** (20.8%) |
| Technology lines with no discount | **833** |
| Lines with sales 100 to 500 and quantity of 3 or more | **1,901** (19.0%) |

## 5. Actionable Retail Recommendations

These come from counts only, so each one is a next step to test, not a conclusion.

1. **Investigate loss-making lines first.** Nearly 1 in 5 order lines loses money. Next step: break the 1,871 lines down by category, sub-category, and discount band to find where the losses come from before changing prices or discounts.
2. **Check West region profitability.** The West holds about one third of all lines, so a margin problem there has the biggest effect. Compare its profit margin with the other three regions.
3. **Build a repeat-customer view.** With about 6 orders per customer, retention matters. Plan: RFM segmentation and a cohort retention analysis.
4. **Fix date handling.** Convert text dates to `DATE`, then validate that every return date falls after its order date using a join between `product_returns` and `storesales`.

## 6. Repository Structure

```
sql-retail-analytics/
├── README.md
├── data/
│   └── storesales.csv
├── SQL/
│   ├── DDL/
│   │   ├── ddl_lesson1_create_alter.sql
│   │   └── ddl_lesson2_copy_truncate_drop.sql
│   ├── DML/
│   │   ├── dml_lesson1_insert.sql
│   │   ├── dml_lesson2_update_where.sql
│   │   └── dml_lesson3_delete.sql
│   └── DQL/
│       ├── dql_lesson1_select_count.sql
│       └── dql_lesson2_where_filters.sql
└── screenshots/
    ├── DDL/
    ├── DML/
    └── DQL/
```

Screenshots of key results are in `screenshots/`, named by lesson and question.


# SQL Day 2 (Day 12): DQL for Retail Profitability Analysis

## Business Problem
Sales totals alone don't show where a retailer loses money. This analysis uses SQL on a Superstore sales table (9,994 sales lines, 5,009 orders) to find loss-making areas by region, category, sub-category and discount level.

## Topics Covered

| Lesson | Topic | Business question practised |
|---|---|---|
| L1 | Aggregate functions | What are the totals, averages and extremes? |
| L2 | `ORDER BY`, `LIMIT`, `DISTINCT` | Which are the largest sales and biggest losses? |
| L3 | `GROUP BY` | How do regions, categories and segments compare? |
| L4 | `HAVING` | Which groups make a loss or cross a target? |
| L5 | `CASE WHEN` | How do discount level and order size affect results? |

## Tools and SQL Used
- **PostgreSQL 19** with pgAdmin; database `retail`, table `storesales`
- Aggregates: `SUM`, `COUNT`, `COUNT(DISTINCT)`, `AVG`, `MAX`, `MIN`, `ROUND`
- Querying: `WHERE`, `ORDER BY`, `LIMIT`, `DISTINCT`, `GROUP BY`, `HAVING`
- Logic: `CASE WHEN`, conditional aggregation

## Methodology
1. Summarised sales lines with aggregate functions.
2. Ranked the largest sales and the biggest losses.
3. Compared totals by region, category, segment and sub-category.
4. Filtered grouped results with `HAVING` to isolate loss-makers.
5. Banded discounts and order sizes with `CASE WHEN`, then measured loss rates.

## Key Queries

Profit by discount band:

```sql
SELECT CASE
           WHEN discount = 0 THEN 'No Discount'
           WHEN discount <= 0.2 THEN 'Low'
           ELSE 'High'
       END AS discount_band,
       SUM(profit) AS total_profit
FROM storesales
GROUP BY discount_band;
```

Share of loss-making lines by category:

```sql
SELECT category,
       ROUND(100.0 * SUM(CASE WHEN profit < 0 THEN 1 ELSE 0 END)
             / COUNT(*), 2) AS loss_percentage
FROM storesales
GROUP BY category;
```

## Findings

| Discount band | Total profit |
|---|---|
| No Discount | 320,988 |
| Low (up to 20%) | 100,785 |
| High (above 20%) | -135,376 |

| Region | Total sales | Loss-making lines |
|---|---|---|
| West | 725,458 | 9.93% |
| East | 678,781 | 19.42% |
| Central | 501,240 | 31.90% |
| South | 391,722 | 15.99% |

| Category | Total profit | Loss-making lines |
|---|---|---|
| Technology | 145,455 | 14.67% |
| Office Supplies | 122,491 | 14.70% |
| Furniture | 18,451 | 33.66% |

- **Loss-making sub-categories:** Tables (-17,725), Bookcases (-3,473) and Supplies (-1,189).
- **Discounted lines only:** Tables lost 31,002 and Machines lost 23,753.
- **Order size:** 7,415 lines are below 200, 2,111 are from 200 to below 1,000, and 468 are 1,000 or more.
- **Top city by profit** (at least 50 lines): New York City, 62,037.

## Recommendations
1. **Require approval for discounts above 20%**, and track the effect on both sales and profit.
2. **Review Tables pricing and discounting first**, followed by Machines and Bookcases.
3. **Investigate the Central region**, which has the highest share of loss-making lines.
4. **Test bundles or minimum-order offers** to raise the value of small sales lines.

*These findings show associations in historical data. A controlled test is needed to confirm that changing discounts would change sales or profit.*

## Repository Structure

- [SQL scripts](day-12_sql-2_notes/)
- [Query result screenshots](day-12_sql-day-2_Screenshots/)

```text
day-12_SQL/
├── README.md
├── day-12_sql-2_notes/
│   ├── day-12-dql_L1_aggregate_functions.sql
│   ├── day-12-dql_L2_order_by.sql
│   ├── day-12-dql_L3_group_by.sql
│   ├── day-12-dql_L4_having.sql
│   └── day-12-dql_L5_case_when.sql
└── day-12_sql-day-2_Screenshots/
    ├── dql_l1_screenshots/
    │   ├── dql_l1_q1_technology_lines_1847.png
    │   ├── dql_l1_q2_consumer_sales_and_profit_rounded.png
    │   ├── dql_l1_q3_customers_in_2014_693.png
    │   ├── dql_l1_q4_largest_sale_and_biggest_loss.png
    │   └── dql_l1_q5_loss_lines_1871_avg_discount_0_4809.png
    ├── dql_l2_screenshots/
    │   ├── dql_l2_q1_top_10_sales_lines_22638.png
    │   ├── dql_l2_q2_top_10_losses_minus_6599.png
    │   ├── dql_l2_q3_technology_no_discount_top_5_17499.png
    │   ├── dql_l2_q4_first_10_customers_a_to_z.png
    │   └── dql_l2_q5_consumer_sales_by_region_15_rows.png
    ├── dql_l3_screenshots/
    │   ├── dql_l3_q1_total_sales_by_region.png
    │   ├── dql_l3_q2_total_profit_by_category.png
    │   ├── dql_l3_q3_distinct_orders_by_segment.png
    │   ├── dql_l3_q4_sales_profit_by_sub_category.png
    │   └── dql_l3_q5_discounted_lines_profit_by_region.png
    ├── dql_l4_screenshots/
    │   ├── dql_l4_q1_loss_making_sub_categories.png
    │   ├── dql_l4_q2_states_sales_above_100000.png
    │   ├── dql_l4_q3_customers_over_10_orders.png
    │   ├── dql_l4_q4_discounted_sub_category_losses.png
    │   └── dql_l4_q5_top_5_cities_by_profit.png
    └── dql_l5_screenshots/
        ├── dql_l5_q1_order_size_labels.png
        ├── dql_l5_q2_line_count_by_order_size.png
        ├── dql_l5_q3_profit_by_discount_band.png
        ├── dql_l5_q4_loss_lines_by_region.png
        └── dql_l5_q5_loss_percentage_by_category.png


# SQL Day 3 (Day 13): Joins for Retail Returns Analysis

## Business Problem
Sales data alone doesn't show which orders came back or who is responsible for each region. This analysis joins a Superstore sales table (9,994 sales lines, 5,009 orders) with returns and region manager tables to measure returns without overstating sales.

## Topics Covered

| Lesson | Topic | Business question practised |
|---|---|---|
| L1 | `INNER JOIN` | Which orders were returned, and what were they worth? |
| L2 | `LEFT JOIN` | Which orders were not returned, and what is the return rate by region? |
| L3 | Join with `GROUP BY`, `HAVING` | Which reasons, states and sub-categories drive returns? |
| L4 | Three-table join | How do managers compare on sales and returns? |
| L5 | Join pitfalls | How can a join double count sales? |

## Tools and SQL Used
- **PostgreSQL 19** with pgAdmin; database `retail`, table `storesales`
- Practice tables: `pq_returns`, `pq_region_managers`, `product_returns`
- Joins: `INNER JOIN`, `LEFT JOIN`, three-table joins, joins to subqueries
- Other: `COUNT(DISTINCT)`, `SUM`, `ROUND`, `GROUP BY`, `HAVING`

## Methodology
1. Matched sales lines to returns on `order_id` with `INNER JOIN`.
2. Kept all sales with `LEFT JOIN` and used `IS NULL` to isolate orders never returned.
3. Grouped returns by reason, state, category and sub-category.
4. Added region managers with a second join to compare performance.
5. Removed double counting by reducing each table to one row per order before joining.

## Key Queries

Order return rate by region:

```sql
SELECT s.region,
       ROUND(100.0 * COUNT(DISTINCT p.order_id)
             / COUNT(DISTINCT s.order_id), 2) AS order_return_rate
FROM storesales AS s
LEFT JOIN pq_returns AS p
       ON p.order_id = s.order_id
GROUP BY s.region
ORDER BY order_return_rate DESC;
```

Sales and refunds per order, without double counting:

```sql
SELECT s.order_id, s.total_sales, r.total_refund
FROM (
    SELECT order_id, SUM(sales) AS total_sales
    FROM storesales
    GROUP BY order_id) AS s
INNER JOIN (
    SELECT order_id, SUM(refund_amount) AS total_refund
    FROM product_returns
    GROUP BY order_id) AS r
    ON s.order_id = r.order_id;
```

## Findings

| Orders | Orders count | Sales | Profit |
|---|---|---|---|
| Returned | 400 | 189,693 | 22,691 |
| Not returned | 4,609 | 2,107,508 | 263,706 |

| Region | Manager | Total orders | Returned | Return rate | Total sales | Total profit |
|---|---|---|---|---|---|---|
| Central | Anita Rao | 1,175 | 110 | 9.36% | 501,240 | 39,706 |
| South | Sara Khan | 822 | 74 | 9.00% | 391,722 | 46,749 |
| East | Rahul Mehta | 1,401 | 103 | 7.35% | 678,781 | 91,523 |
| West | Vikram Shah | 1,611 | 113 | 7.01% | 725,458 | 108,418 |

| Return reason | Orders | Sales returned |
|---|---|---|
| Damaged | 123 | 44,949 |
| Not Needed | 122 | 69,786 |
| Wrong Item | 96 | 55,327 |
| Late Delivery | 59 | 19,631 |

- **Category:** return rates are close (Furniture 8.11%, Office Supplies 7.99%, Technology 7.97%).
- **Sub-category:** 10 sub-categories are above 8%. The highest are Machines (11.61%), Fasteners (10.23%) and Appliances (9.53%).
- **Returned sales:** Chairs lead (33,652), followed by Copiers (24,100) and Phones (23,451).
- **States:** California (74), New York (46), Texas (43), Illinois (29) and Pennsylvania (21) have at least 20 returned orders.
- **Join risk (practice table `product_returns`):** 2 order IDs appear twice, so a direct join reports sales of 3,962.31 instead of the correct 1,988.47, almost double.
- **Data quality:** order CA-2013-138688 has a refund of 230.09 against sales of 14.62.

## Recommendations
1. **Start with Central**, which has the highest return rate and the lowest profit.
2. **Check packing and handling**, as Damaged is the most common reason.
3. **Review product descriptions and order picking** to reduce Wrong Item returns.
4. **Investigate Machines first**, which has the highest sub-category return rate.
5. **Aggregate before joining** in any report that combines sales with refunds.
6. **Check refunds that exceed the order value**, starting with CA-2013-138688.

## Repository Structure

- [SQL scripts](day-13_sql-3_notes/)
- [Query result screenshots](day-13_sql-day-3_Screenshots/)

day-13_SQL/
├── README.md
├── day-13_sql-3_notes/
│   ├── day-13-dql_L1_inner_join.sql
│   ├── day-13-dql_L2_left_join.sql
│   ├── day-13-dql_L3_join_with_groupby_having.sql
│   ├── day-13-dql_L4_three_table_join.sql
│   └── day-13-dql_L5_Join_pitfalls.sql
└── day-13_sql-day-3_Screenshots/
    ├── dql_l1_screenshots/
    ├── dql_l2_screenshots/
    ├── dql_l3_screenshots/
    ├── dql_l4_screenshots/
    └── dql_l5_screenshots/
``````
Database setup · debugging import errors · table design with constraints · safe data changes (backup first, check with `SELECT` before `UPDATE` or `DELETE`) · data-quality correction · filtering and counting with SQL

# SQL Day 4 (Day 14): DQL for Retail Gap and Customer Analysis

## Business Problem
Ordinary sales reports only show what was sold. They hide regions with a target but no sales, categories that miss their target and customers who never buy a second category. This analysis uses SQL on a Superstore sales table (9,994 sales lines, 5,009 orders) to find those gaps.

## Topics Covered

| Lesson | Topic | Business question practised |
|---|---|---|
| L1 | `RIGHT JOIN`, `FULL JOIN` | Which regions are missing a manager or a target? |
| L2 | Self join | Which products are bought together? |
| L3 | `CROSS JOIN` | Where is nothing being sold? |
| L4 | `UNION`, `UNION ALL` | How can separate results form one report? |
| L5 | `INTERSECT`, `EXCEPT` | Which customers buy both categories, and which don't? |

## Tools and SQL Used
- **PostgreSQL 19** with pgAdmin; database `retail`, table `storesales`
- Practice tables: `pq_returns`, `pq_region_managers`, `region_targets`
- Joins: `RIGHT JOIN`, `FULL OUTER JOIN`, self join, `CROSS JOIN`, `LEFT JOIN`
- Set operators: `UNION`, `UNION ALL`, `INTERSECT`, `EXCEPT`
- Other: `COALESCE`, `COUNT(DISTINCT)`, `ROUND`, `GROUP BY`, subqueries

## Methodology
1. Compared the manager and target tables to find mismatched regions.
2. Used self joins to pair products and sub-categories within the same order.
3. Built every region and category combination with `CROSS JOIN`, then attached sales with `LEFT JOIN`.
4. Stacked results into top and bottom lists, a grand total report and a returns summary.
5. Compared customer lists with `INTERSECT` and `EXCEPT`.

## Key Queries

Category target against actual sales:

```sql
SELECT r.region,
       c.category,
       ROUND(r.sales_target::numeric / 3, 2) AS category_target,
       ROUND(COALESCE(SUM(s.sales), 0)::numeric, 2) AS actual_sales,
       ROUND(COALESCE(SUM(s.sales), 0)::numeric
             - r.sales_target::numeric / 3, 2) AS gap
FROM region_targets AS r
CROSS JOIN (SELECT DISTINCT category FROM storesales) AS c
LEFT JOIN storesales AS s
       ON s.region = r.region
      AND s.category = c.category
GROUP BY r.region, c.category, r.sales_target
ORDER BY r.region, c.category;
```

Customers who bought Furniture but never Technology:

```sql
SELECT COUNT(*) AS total_customers
FROM (
    SELECT customer_id FROM storesales WHERE category = 'Furniture'
    EXCEPT
    SELECT customer_id FROM storesales WHERE category = 'Technology'
) AS furniture_only;
```

## Findings

| Category | Total sales |
|---|---|
| Technology | 836,154 |
| Furniture | 742,000 |
| Office Supplies | 719,047 |

| Central region | Target | Actual sales | Gap |
|---|---|---|---|
| Furniture | 183,333 | 163,797 | -19,536 |
| Office Supplies | 183,333 | 167,026 | -16,307 |
| Technology | 183,333 | 170,416 | -12,917 |

- **Region gaps:** North has a target but no manager and no sales in any of the 17 sub-categories. South has a manager but no target.
- **Top sub-categories:** Phones (330,007), Chairs (328,449) and Storage (223,844).
- **Bottom sub-categories:** Fasteners (3,024), Labels (12,486) and Envelopes (16,476).
- **Returns:** 400 of 5,009 orders (about 8%), worth 189,693 in sales.
- **Cross-selling:** of 707 Furniture customers, 618 also bought Technology and 89 did not.

## Recommendations
1. **Check the North region** to confirm whether it is operating or its data is missing.
2. **Set a target for South** so that its performance can be measured.
3. **Review Furniture in Central first**, as it has the largest gap.
4. **Send a Technology offer** to the 89 Furniture-only customers.
5. **Break down returns** by reason and sub-category to decide what to fix first.

*Category targets assume each region's target is split equally across the three categories.*

## Repository Structure

- [SQL scripts](day-14_sql-4_notes/)
- [Query result screenshots](day-14_sql-day-4_Screenshots/)

```text
day-14_SQL/
├── README.md
├── day-14_sql-4_notes/
│   ├── day-14-dql_L1_right_full_join.sql
│   ├── day-14-dql_L2_self_join.sql
│   ├── day-14-dql_L3_cross_join.sql
│   ├── day-14-dql_L4_union.sql
│   └── day-14-dql_L5_intersect_except.sql
└── day-14_sql-day-4_Screenshots/
    ├── dql_l1_screenshots/
    ├── dql_l2_screenshots/
    ├── dql_l3_screenshots/
    ├── dql_l4_screenshots/
    └── dql_l5_screenshots/
```
# SQL Day 5 (Day 15): DQL with CASE WHEN for Retail Business Rules

## Business Problem
Raw sales rows do not say which orders lose money, how heavy discounting affects profit or which customers matter most. This analysis uses `CASE WHEN` on a Superstore sales table (9,994 sales lines, 5,009 orders) to turn business rules into labels and side-by-side reports.

## Topics Covered

| Lesson | Topic | Business question practised |
|---|---|---|
| L1 | `CASE WHEN` | How can each sales line be labelled? |
| L2 | `CASE` with `GROUP BY` | How do discount bands compare? |
| L3 | Conditional aggregation | Where are losses and returns concentrated? |
| L4 | Pivot with `CASE` and `FILTER` | How do regions compare side by side? |
| L5 | Business rules | Which targets, products and customers need action? |

## Tools and SQL Used
- **PostgreSQL 19** with pgAdmin; database `retail`, table `storesales`
- Practice tables: `pq_returns`, `region_targets`
- `CASE WHEN`, `SUM` and `COUNT` with `CASE`, `FILTER (WHERE ...)`
- `GROUP BY`, `LEFT JOIN`, `COUNT(DISTINCT)`, `COALESCE`, `ROUND`, custom `ORDER BY`, subqueries

## Methodology
1. Labelled individual sales lines by profit, size, discount and delivery type.
2. Grouped the labels to compare discount bands, order quantity and key states.
3. Counted losses and returns with conditional aggregation.
4. Built pivot reports for region, category, segment and ship mode.
5. Applied business rules for target status, product action and customer tier.

## Key Queries

Sales and profit by discount band:

```sql
SELECT CASE
           WHEN discount = 0 THEN 'None'
           WHEN discount <= 0.2 THEN 'Low'
           ELSE 'High'
       END AS discount_band,
       SUM(sales)  AS total_sales,
       SUM(profit) AS total_profit
FROM storesales
GROUP BY discount_band;
```

Customer tiers:

```sql
SELECT customer_type, COUNT(*) AS customer_count
FROM (
    SELECT customer_id,
           CASE
               WHEN SUM(sales) >= 10000 THEN 'VIP'
               WHEN SUM(sales) >= 2000 THEN 'Regular'
               ELSE 'Occasional'
           END AS customer_type
    FROM storesales
    GROUP BY customer_id
) AS customers
GROUP BY customer_type;
```

## Findings

| Discount band | Sales | Profit | Margin |
|---|---|---|---|
| None | 1,087,908 | 320,988 | 29.5% |
| Low (up to 20%) | 846,522 | 100,785 | 11.9% |
| High (above 20%) | 362,770 | -135,376 | -37.3% |

| Category | Sales lines | Loss lines | Loss % |
|---|---|---|---|
| Furniture | 2,121 | 714 | 33.66% |
| Office Supplies | 6,026 | 886 | 14.70% |
| Technology | 1,847 | 271 | 14.67% |

- **Loss-making sub-categories:** Tables (-17,725), Bookcases (-3,473) and Supplies (-1,189).
- **Tables by region:** East -11,025, South -4,623, Central -3,560, West +1,483.
- **Returns by region (orders):** Central 9.4%, South 9.0%, East 7.4%, West 7.0%.
- **Targets:** West and East achieved, Central missed and North has no sales.
- **Customers:** 20 VIP, 420 Regular and 353 Occasional.

## Recommendations
1. **Require approval for discounts above 20%**, as this band loses money.
2. **Fix Tables, starting in East**, by reviewing its discounts and pricing.
3. **Investigate returns in Central and South**, which have the highest rates.
4. **Protect the 20 VIP customers** with loyalty offers and move Regular customers up.

## Repository Structure

- [SQL scripts](day-15_sql-5_notes/)
- [Query result screenshots](day-15_sql-day-5_Screenshots/)

```text
day-15_SQL/
├── README.md
├── day-15_sql-5_notes/
│   ├── day-15-dql_L1_case_when.sql
│   ├── day-15-dql_L2_case_group_by.sql
│   ├── day-15-dql_L3_conditional_aggregation.sql
│   ├── day-15-dql_L4_pivot_filter.sql
│   └── day-15-dql_L5_case_business_rules.sql
└── day-15_sql-day-5_Screenshots/
    ├── dql_l1_screenshots/
    ├── dql_l2_screenshots/
    ├── dql_l3_screenshots/
    ├── dql_l4_screenshots/
    └── dql_l5_screenshots/
```

# SQL Day 6 (Day 16): Handling Missing Data in Retail SQL

## Business Problem
Missing values can distort return rates, target achievement and averages without raising an error. This analysis uses SQL on a Superstore sales table (9,994 sales lines, 5,009 orders) to report returns, regional targets and profitability correctly when data is incomplete.

## Topics Covered

| Lesson | Topic | Business question practised |
|---|---|---|
| L1 | `IS NULL` | Which orders were never returned? |
| L2 | `COALESCE` | How should gaps appear in a report? |
| L3 | `NULLIF` | How can ratios avoid divide-by-zero errors? |
| L4 | Type conversion | How can postal codes, dates and numbers be formatted correctly? |
| L5 | NULL in aggregates and `CASE` | How do missing values change counts and averages? |

## Tools and SQL Used
- **PostgreSQL 19** with pgAdmin; database `retail`, table `storesales`
- Practice tables: `pq_returns`, `pq_region_managers`, `region_targets`
- NULL handling: `IS NULL`, `COALESCE`, `NULLIF`, `NULLS LAST`
- Joins: `LEFT JOIN`, `RIGHT JOIN`, `FULL JOIN`
- Other: `CAST`, `::`, `LPAD`, `CONCAT`, `COUNT`, `SUM`, `AVG`, `FILTER`, `CASE`, `GROUP BY`

## Methodology
1. Separated returned and non-returned sales lines with a `LEFT JOIN` and `IS NULL`.
2. Combined managers and targets with a `FULL JOIN` to find gaps.
3. Used `NULLIF` to protect ratios from divide-by-zero errors.
4. Converted data types for postal codes, dates and shipping days.
5. Compared averages with a missing target ignored and counted as zero.

## Key Queries

Target achievement by region:

```sql
SELECT r.region,
       COALESCE(SUM(s.sales), 0) AS actual_sales,
       ROUND(100.0 * COALESCE(SUM(s.sales), 0)
             / NULLIF(r.sales_target, 0), 2) AS achievement_pct
FROM storesales AS s
RIGHT JOIN region_targets AS r
       ON r.region = s.region
GROUP BY r.region;
```

Order return rate by region:

```sql
SELECT s.region,
       ROUND(100.0 * COUNT(DISTINCT CASE WHEN p.return_reason IS NOT NULL THEN s.order_id END)
             / NULLIF(COUNT(DISTINCT s.order_id), 0), 2) AS return_rate
FROM storesales AS s
LEFT JOIN pq_returns AS p
       ON p.order_id = s.order_id
GROUP BY s.region;
```

## Findings

| Area | Finding |
|---|---|
| Returns | 400 of 5,009 orders (about 8%), covering 805 of 9,994 sales lines |
| Return reasons | Damaged (123) and Not Needed (122) are about 61% of returned orders |
| Return rate | Highest in Central (9.36%), lowest in West (7.01%) |
| Target achievement | East 104.43%, West 103.64%, Central 91.13%, North 0% (no sales) |
| Data gaps | North has no manager; South has no target |
| Profit margin | Tables -9% and Bookcases -3%; Paper 43% |
| Loss-making lines | Highest share in Central (31.90%), lowest in West (9.93%) |
| Discounts | Discounted Tables lines average 33.74% off |
| Average target | 550,000 ignoring the missing value; 440,000 counting it as zero |

## Recommendations
1. **Review packaging and handling** to reduce damaged returns.
2. **Test a lower discount limit on Tables** and track sales and margin.
3. **Investigate Central** for its target shortfall, returns and loss-making lines.
4. **Assign a manager to North** and set a target for South.
5. **State how missing values are treated** in every report.

*Target and sales periods were not confirmed to match, so achievement percentages are indicative.*

## Repository Structure

- [SQL scripts](day-16_sql-6_notes/)
- [Query result screenshots](day-16_sql-day-6_Screenshots/)

```text
day-16_SQL/
├── day-16_sql-6_notes/
│   ├── day-16-dql_L1_null_basics.sql
│   ├── day-16-dql_L2_coalesce.sql
│   ├── day-16-dql_L3_nullif.sql
│   ├── day-16-dql_L4_type_conversion.sql
│   └── day-16-dql_L5_null_aggregates.sql
└── day-16_sql-day-6_Screenshots/
    ├── dql_l1_screenshots/
    ├── dql_l2_screenshots/
    ├── dql_l3_screenshots/
    ├── dql_l4_screenshots/
    └── dql_l5_screenshots/
```
# SQL Day 7 (Day 17): Date, Text and Calendar Analysis for Retail

## Business Problem
A retailer needs to know how sales change over time, how fast orders ship and which periods have no sales. The raw table stores dates as text and has no row for a day without sales. This analysis uses SQL date, text and series functions on a Superstore sales table (9,994 sales lines, 5,009 orders).

## Topics Covered

| Lesson | Topic | Business question practised |
|---|---|---|
| L1 | `EXTRACT` | Which years, quarters and months sell the most? |
| L2 | `DATE_TRUNC`, `TO_CHAR` | What is the monthly and quarterly trend? |
| L3 | Date arithmetic | How long does shipping take? |
| L4 | Text functions | How can names and labels be cleaned and searched? |
| L5 | `generate_series` | Which days or months have no sales? |

## Tools and SQL Used
- **PostgreSQL 19** with pgAdmin; database `retail`, table `storesales`
- Dates: `EXTRACT`, `DATE_TRUNC`, `TO_CHAR`, date subtraction, `generate_series`, `::date`
- Text: `UPPER`, `LENGTH`, `SPLIT_PART`, `CONCAT`, `ILIKE`, `TRIM`, `INITCAP`
- Other: `LEFT JOIN`, `COALESCE`, `COUNT(DISTINCT)`, subqueries

## Methodology
1. Converted text dates to the `date` type.
2. Built yearly, quarterly, monthly and weekday views.
3. Measured shipping days by ship mode and the gap between each customer's orders.
4. Cleaned and searched customer, location and product text.
5. Created complete calendars so that empty days show as zero.

## Key Queries

Monthly sales with a complete calendar:

```sql
SELECT d::date AS month_start,
       COALESCE(SUM(s.sales), 0) AS total_sales
FROM generate_series(date '2011-01-01', date '2014-12-31',
                     interval '1 month') AS d
LEFT JOIN storesales AS s
       ON d::date = DATE_TRUNC('month', s.order_date::date)
GROUP BY d
ORDER BY d;
```

Rolling 90-day sales:

```sql
SELECT SUM(sales) AS last_90_days_sales
FROM storesales
WHERE order_date::date >
      (SELECT MAX(order_date::date) FROM storesales) - 90;
```

## Findings

| Year | Sales | Profit | Orders |
|---|---|---|---|
| 2011 | 484,247 | 49,544 | 969 |
| 2012 | 470,533 | 61,619 | 1,038 |
| 2013 | 608,474 | 81,727 | 1,310 |
| 2014 | 733,947 | 93,508 | 1,692 |

- **Growth in 2014:** sales rose about 21% and profit about 14% over 2013.
- **Season:** November (349,120) and December (332,177) are the strongest calendar months.
- **Recent sales:** the last 90 days of data brought 277,076.
- **Weekdays:** Friday had 918 orders and Sunday only 92.
- **Shipping days:** Same Day 0.04, First Class 2.18, Second Class 3.24, Standard Class 5.01.
- **Empty days:** January 2014 had 7 days without sales.

## Recommendations
1. **Plan stock and staff early** for November and December.
2. **Find out why profit grew more slowly than sales** in 2014, starting with discounts.
3. **Test a weekend offer**, as Sunday orders are very low.
4. **Track shipping days against these averages** to catch late orders.

## Repository Structure

- [SQL scripts](day-17_sql-7_notes/)
- [Query result screenshots](day-17_sql-day-7_Screenshots/)

```text
day-17_SQL/
├── README.md
├── day-17_sql-7_notes/
│   ├── day-17-dql_L1_date_parts.sql
│   ├── day-17-dql_L2_date_trunc_to_char.sql
│   ├── day-17-dql_L3_date_arithmetic.sql
│   ├── day-17-dql_L4_text_functions.sql
│   └── day-17-dql_L5_generate_series.sql
└── day-17_sql-day-7_Screenshots/
    ├── dql_l1_screenshots/
    ├── dql_l2_screenshots/
    ├── dql_l3_screenshots/
    ├── dql_l4_screenshots/
    └── dql_l5_screenshots/
```
# Retail SQL Analytics: Day 18 (Subqueries and Query Execution Order)

**Platform:** PostgreSQL 19 · pgAdmin 4
**Dataset:** Superstore retail sales (`storesales`, 9,994 order lines), with `pq_returns` and `region_targets`

---

## 1. Business Problem / Objective

Many retail questions need one result before another can be answered, such as comparing each sale with the average or finding customers who never returned an order. The objective was to answer these questions with subqueries and to understand the order in which SQL runs a query.

## 2. Tools & Queries Used

| Lesson | Technique | Business use | Queries |
|---|---|---|---|
| L1 | Scalar subquery | Compare with average, maximum and total | [SQL](../day-18_SQL/day-18_SQL_lessons/day-18-dql_L1_scalar_subquery.sql) |
| L2 | `IN`, `NOT IN` | Returned orders and category buyers | [SQL](../day-18_SQL/day-18_SQL_lessons/day-18-dql_L2_in_not_in.sql) |
| L3 | Subquery in `FROM` | Order value and customer groups | [SQL](../day-18_SQL/day-18_SQL_lessons/day-18-dql_L3_subquery_in_from.sql) |
| L4 | `EXISTS`, `NOT EXISTS` | Find what exists or is missing | [SQL](../day-18_SQL/day-18_SQL_lessons/day-18-dql_L4_exists.sql) |
| L5 | `WHERE`, `HAVING`, execution order | Filter rows and groups correctly | [SQL](../day-18_SQL/day-18_SQL_lessons/day-18-dql_L5_order_of_execution.sql) |

## 3. Methodology & Key Steps

1. Used single-value subqueries to compare order lines with the average and maximum sale, and to calculate each category's share of sales.
2. Matched sales against the returns table with `IN` and `EXISTS`.
3. Totalled sales per order and per customer first, then summarised those totals in an outer query.
4. Used `NOT EXISTS` to find a target region without sales and customers without returns.
5. Filtered rows with `WHERE` and groups with `HAVING`. A column alias cannot be used in `WHERE`, because `WHERE` runs before `SELECT`.

## 4. Quantified Findings

| Area | Finding |
|---|---|
| Sales lines | 2,360 lines (23.6%) are above the average line sale. The largest line is 22,638.48. |
| Category share | Technology 36.4%, Furniture 32.3%, Office Supplies 31.3%. |
| Returns | 400 of 5,009 orders (8.0%) were returned, worth about 189,693 in sales (8.3%). |
| Order value | The average order is 458.61, and 1,379 orders are above it. |
| Customers | The average customer spent 2,896.85. By orders placed: 99 placed 1–3, 453 placed 4–7 and 241 placed 8 or more. |
| Loyalty | 25 customers have more than 10 orders and over 5,000 in sales. |
| Cross-selling | 618 customers bought both Technology and Furniture. 89 bought Furniture but never Technology. |
| Season | November is the best month across all years (349,120). |
| Targets | The North region has a target but no sales. |
| 2014 | Phones is the only sub-category with sales above 100,000. |

## 5. Actionable Retail Recommendations

1. The returns team should record return reasons and review the products in returned orders, because returns account for about 8% of sales.
2. The marketing team should offer Technology products to the 89 customers who have bought Furniture but no Technology.
3. The store should reward the 25 high-value repeat customers to help keep their business.
4. Inventory and staffing plans should be ready before November, which is the strongest sales month.
5. Management should check whether the North region target is an error or a market that has not been served yet.

---

[View result screenshots](../day-18_SQL/day-18_SQL_Screenshots/)
