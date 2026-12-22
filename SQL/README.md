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
```
Database setup · debugging import errors · table design with constraints · safe data changes (backup first, check with `SELECT` before `UPDATE` or `DELETE`) · data-quality correction · filtering and counting with SQL
