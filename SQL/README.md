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

## 7. How to Reproduce

1. Create a database named `retail`.
2. Run `ddl_lesson1_create_alter.sql`, which also contains the `storesales` table definition.
3. Import `data/storesales.csv` into `storesales` (header on, delimiter `,`). If you see an encoding error, import with `WIN1252`.
4. Run the other `.sql` files in order, one query at a time.

`product_returns` and `store_managers` are small practice tables with invented values, used to learn data changes safely. All business findings come from `storesales`.

## 8. Skills Demonstrated

Database setup · debugging import errors · table design with constraints · safe data changes (backup first, check with `SELECT` before `UPDATE` or `DELETE`) · data-quality correction · filtering and counting with SQL
