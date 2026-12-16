# data-analyst-journey
My data analyst learning journey and projects.

## Day 1: Superstore Sales Analysis (Google Sheets)

### Business questions
1. Which regions generate the most sales and profit?
2. Which categories and sub-categories are the most and least profitable?
3. Are higher discounts linked to lower profit margins?

### Data cleaning
- Imported Superstore.csv (9,994 rows, 21 columns)
- Removed 1 duplicate row (ignoring Row ID); 9,993 rows remain
- Added a Profit Margin column (Profit / Sales)

### Findings
1. **Regions:** I found that the West region has the highest sales (725,458) and profit (108,418).
2. **Categories:** Technology earns the most profit. Furniture sells almost as much as Office Supplies but earns only about 2.5% margin. Tables (-17,725), Bookcases (-3,472) and Supplies (-1,189) lose money.
3. **Discounts:** Central has the highest average discount (about 24%) and the lowest profit margin (about 7.9%). The two may be linked.

### Tools used
Google Sheets: Remove Duplicates, Filters, Pivot Tables

## Day 2: Excel formulas on Superstore data (Google Sheets)

**Workbook:** `superstore_clean.xlsx`
- Tab `Superstore`: cleaned data (9,993 rows) with the helper columns I added: `Profit Margin` (V), `Result` (W), `Discount Band` (X), `Order Size` (Y)
- Tab `day-2`: every practice question, my answer and the formula I used (questions in column A, answers in B, formulas in C)

### Business questions
1. How many order lines lose money, and how large are those losses compared with the profit?
2. How does the discount level relate to profit?
3. How do I pull a specific detail (customer, product) from an ID?

### 1. Conditional totals, counts and averages (SUMIF, COUNTIF, AVERAGEIF)

| Question | Formula | Result |
|---|---|---|
| Total sales, Central | `=SUMIF(Superstore!M:M,"Central",Superstore!R:R)` | 501,239.89 |
| Total profit, Technology | `=SUMIF(Superstore!O:O,"Technology",Superstore!U:U)` | 145,454.95 |
| Total of all losses | `=SUMIF(Superstore!U:U,"<0",Superstore!U:U)` | -156,119.23 |
| Total of all profitable rows | `=SUMIF(Superstore!U:U,">0",Superstore!U:U)` | 442,528.31 |
| Losses as a share of profits | `=-B6/B7` | 35.28% |
| Rows in the West region | `=COUNTIF(Superstore!M2:M9994,"West")` | 3,203 |
| Loss-making rows | `=COUNTIF(Superstore!U2:U9994,"<0")` | 1,870 |
| Share of rows that lose money | `=B17/COUNT(Superstore!U2:U9994)` | 18.71% |
| Average discount, Central | `=AVERAGEIF(Superstore!M:M,"Central",Superstore!T:T)` | 24.04% |

I also tested the same functions on a small 7-row sample first (sheet rows 2-8) and checked the answers by hand before using whole columns.

### 2. Helper columns with IF and nested IF

| Column | Logic | Formula |
|---|---|---|
| Result (W) | Loss, Break-even or Profit | `=IF(U2<0,"Loss",IF(U2=0,"Break-even","Profit"))` |
| Discount Band (X) | No discount, Low (up to 20%), Medium (up to 50%), High (above 50%) | `=IF(T2=0,"No discount",IF(T2<=0.2,"Low",IF(T2<=0.5,"Medium","High")))` |
| Order Size (Y) | Large (1,000 or more), Medium (200 or more), otherwise Small | `=IF(R2>=1000,"Large",IF(R2>=200,"Medium","Small"))` |

Check on each helper column: the group counts add up to all 9,993 rows.
- Result: 1,870 Loss + 65 Break-even + 8,058 Profit
- Order Size: 468 Large + 2,110 Medium + 7,415 Small

### 3. Lookups (XLOOKUP, VLOOKUP, INDEX/MATCH)
- Looked up the customer name for ID SO-20335 with all three methods and got the same answer (Sean O'Donnell).
- Found the product name for Row ID 9 (DXL Angle-View Binders with Locking Rings by Samsill).
- Found the largest single sale with `MAX` (22,638.48), then looked up its product (Cisco TelePresence System EX90 Videoconferencing Unit) and customer (Sean Miller).
- Wrapped a lookup in `IFERROR` so an ID that does not exist shows "Not found" instead of an error.
- Noted that a lookup returns only the first match. Customer AA-10480 appears in several cities, so the city lookup shows only the first one.

### Key findings
- 1,870 of 9,993 order lines (18.71%) lose money. Together they lose 156,119, which equals about 35% of the profit earned by the profitable rows (442,528).
- A further 65 rows break even.
- Orders with a discount above 50% (856 rows) lost 76,559 in total. Orders with no discount earned 320,988.
- Central has the highest average discount (24%), which fits the low profit margin I found in Day 1.


### Tools used
Google Sheets: SUMIF, COUNTIF, AVERAGEIF, IF (nested), XLOOKUP, VLOOKUP, INDEX/MATCH, IFERROR, MAX

## Day 3: Statistics basics, charts and correlation (Google Sheets)

**Workbook:** `superstore_clean.xlsx`, tab `day-3` (questions in column A, answers in B, formulas in C)

### Business questions
1. What is a "typical" order, and how varied are profit, quantity and discount?
2. Which orders are unusual (outliers)?
3. How do sub-categories, regions, years and discounts compare visually?
4. Which numbers move together?

### 1. Mean, median and mode
| Measure | Formula | Result |
|---|---|---|
| Quantity: mean / median / mode | `=AVERAGE(...)`, `=MEDIAN(...)`, `=MODE(...)` | 3.79 / 3 / 3 |
| Profit: mean / median | | 28.66 / 8.67 |
| Discount: mean / median / mode | | 0.156 / 0.2 / 0 |

- Profit is skewed by a few very profitable orders, so the mean (28.66) is far above the median (8.67).
- The most common discount is 0 (about 48% of order lines), but the median is 0.2 and the mean is 0.156, so the data is lumpy.

### 2. Spread and outliers (Profit)
- Min -6,599.98, max 8,399.98, range 14,999.95.
- Q1 = 1.73, Q3 = 29.36, IQR = 27.63 (`=QUARTILE(range,1)` and `=QUARTILE(range,3)`).
- Standard deviation = 234.27, about eight times the mean (28.66), so profit varies a lot from order to order.
- Outlier fences: upper = Q3 + 1.5 x IQR = 70.81, lower = Q1 - 1.5 x IQR = -39.72.
- 1,277 rows are above the upper fence and 604 are below the lower fence.

### 3. Charts
- **Bar chart, profit by sub-category:** Tables (-17,725), Bookcases (-3,473) and Supplies (-1,189) lose money.
- **Column chart, sales and profit by region:** Central sells more than South (501,240 vs 391,722) but earns less profit (39,706 vs 46,749).
- **Line chart, sales by order year:** sales dipped slightly in 2012 (470,533), then grew in 2013 (608,474) and 2014 (733,947).
- **Scatter chart, average profit by discount level:** average profit per order line is 66.90 with no discount and 24.70 at 20%. It turns negative from 30% (-45.83) and reaches its lowest at 50% (-310.70).
- **Pie chart, sales by segment:** Consumer 50.6%, Corporate 30.7%, Home Office 18.7%.
- Chart choice guide: bar for comparing categories, line for change over time, scatter for the relationship between two numbers, pie for the share of a whole with few parts.

### 4. Correlation (`=CORREL(range1, range2)`)
| Pair | r | Reading |
|---|---|---|
| Sales and Profit | 0.48 | moderate positive |
| Quantity and Sales | 0.20 | weak positive |
| Discount and Profit | -0.22 | weak negative |
| Discount and Sales | -0.03 | essentially none |
| Quantity and Profit | 0.07 | essentially none |

- I built a full 4 x 4 correlation table (Sales, Quantity, Discount, Profit). Strongest pair: Sales and Profit. Weakest: Discount and Quantity (r = 0.01).

### Key findings
- A typical order line earns about 8.67 in profit, much less than the mean of 28.66.
- Average profit per order falls as the discount rises, and discounts above 20% lose money on average.
- Bigger discounts do not go with bigger sales (r = -0.03).

- ## Day 4: Cleaning messy data (Google Sheets)

**Workbook:** `messy_day4.xlsx` (tabs: original Messy, cleaning, cleaning log, scorecard)
**Data:** practice file made from a 1,225-row sample of Superstore with common data errors added on purpose, so every fix could be checked.

### Business question
Can I trust this data? What is wrong with it, and what did I change?

### 1. Profiling (measure first, change nothing)
| Check | Formula | Found |
|---|---|---|
| Data rows | `=COUNTA(range)` | 1,225 |
| Blank cells | `=COUNTBLANK(range)` | Postal Code 40, Discount 20 |
| Text instead of numbers or dates | `=SUMPRODUCT(--ISTEXT(range))` | Order Date 40, Sales 30, Profit 12 ("N/A") |
| Impossible values | `=COUNTIF(range,"<0")`, `">1"` | Quantity below 0: 8, Discount above 1: 10 |
| Labels not exactly valid | `=SUMPRODUCT(--EXACT(range,"label"))` | Region 35, Segment 20, Ship Mode 28 |

### 2. Fixing text
- Trimmed extra spaces and fixed capitalisation with `TRIM` and `PROPER`, working in helper columns, then pasting values only.
- Used a safer formula for names so correct names such as McMath are not damaged: `=IF(EXACT(F2,LOWER(F2)),PROPER(TRIM(F2)),TRIM(F2))`.
- Fixed Ship Mode typos with Find and replace (match entire cell contents).
- Counted changes with `=SUMPRODUCT(--NOT(EXACT(original,cleaned)))`: Customer Name 80, Region 35, Segment 20, Ship Mode 28.

### 3. Duplicates and blanks
- Counted duplicates before removing them: `=ROWS(range)-ROWS(UNIQUE(range))` gave 25. Removed them with Data cleanup, leaving 1,200 rows.
- Cleaned the text first, because `West` and `west ` would hide duplicates.
- Replaced the 12 "N/A" Profit cells with real blanks. A missing profit is unknown, not zero.
- Left Postal Code (40) and Discount (20) blank: unknown values, and guessing could be wrong.
- Built a missing-value report with `=BYCOL(range,LAMBDA(c,COUNTBLANK(c)))`.

### 4. Dates and numbers stored as text
- Converted 30 text Sales values (such as `$1,706.18`) with `SUBSTITUTE` and `VALUE`, and 40 text Order Dates with `DATE`, `RIGHT`, `MID` and `LEFT`.
- Total Sales changed from 309,296.47 to 307,530.23: converting text added about 4,669, and removing duplicates took out about 6,435.
- Years in the data after cleaning: 2011, 2012, 2013, 2014.

### 5. Impossible values
- Negative Quantity (8 rows): assumed a sign typo, so used `ABS()`.
- Discount above 1 (10 rows): assumed a percent typed as a whole number, so divided by 100.
- Added data validation: Quantity a whole number of 1 or more, Discount between 0 and 1.
- Both fixes are assumptions, and I recorded them in the log.

### Before and after
| Check | Before | After |
|---|---|---|
| Rows | 1,225 | 1,200 |
| Duplicates | 25 | 0 |
| Customer Name problems | 80 | 0 |
| Region / Segment / Ship Mode invalid | 35 / 20 / 28 | 0 |
| Sales stored as text | 30 | 0 |
| Order Date stored as text | 40 | 0 |
| Profit stored as "N/A" | 12 | 0 |
| Negative Quantity / Discount above 1 | 8 / 10 | 0 |
| Blank Postal Code / Discount / Profit | 40 / 20 / 12 | 40 / 20 / 12 (kept on purpose) |

### Tools used
Google Sheets: TRIM, PROPER, EXACT, SUMPRODUCT, COUNTBLANK, UNIQUE, FILTER, BYCOL, VALUE, SUBSTITUTE, DATE, Find and replace, Remove duplicates, Data validation

### Tools used
Google Sheets: AVERAGE, MEDIAN, MODE, QUARTILE, STDEV, CORREL, COUNTIF, pivot tables, column / bar / line / scatter / pie charts

## Day 5: Pivot tables in depth (Google Sheets)

**Workbook:** `superstore_clean`, tabs Day-5-lesson 1 to Day-5-Lesson4
**Data:** Superstore, 9,993 rows

### Business questions
1. How do sales and profit change over time and across categories and regions?
2. Which products, customers and states drive or lose money?
3. Which discounts and segments matter most?

### 1. Group dates, and rows with columns together
- Grouped Order Date by year and month, and built Region x Category grids.
- Sales growth 2011 to 2014: Office Supplies 62%, Technology 55%, Furniture 37%. Technology added slightly more rupees, but Office Supplies grew faster in percent.
- Central earns 39,706 overall, but its Furniture loses 2,871, which a plain Region pivot hides.
- Biggest sales months: November, December and September.

### 2. Show as a percentage, and calculated fields
- West has the largest share of sales (31.6%). East depends most on Technology (39% of its sales).
- Calculated field `=SUM(Profit)/SUM(Sales)`: overall margin 12.47%. Labels has the highest margin (44%) and Tables the lowest (-9%).
- Margin by region: West 14.9%, East 13.5%, South 11.9%, Central 7.9%. Central also has the highest average discount (24%).
- I used SUM(Profit)/SUM(Sales) (12.47%) instead of the average of row margins (12.03%), because the ratio of sums gives each rupee of sales equal weight.

### 3. Slicers and Top N
- Top 5 customers by profit: Tamara Chand 8,981; Raymond Buch 6,976; Sanjit Chand 5,757; Hunter Lopez 5,622; Adrian Barton 5,445.
- Top 5 states by sales: California 457,688; New York 310,876; Texas 170,188; Washington 138,641; Pennsylvania 116,512.
- Bottom 5 states by profit: Texas -25,729; Ohio -16,959; Pennsylvania -15,560; Illinois -12,608; North Carolina -7,491.
- Texas and Pennsylvania are in the top 5 for sales and the bottom 5 for profit, so high sales do not guarantee profit.
- Corporate segment: sales 706,146, profit 91,979. Consumer customers in the West: profit 57,451.
- A slicer filters every pivot on the same data. For practice questions I used each pivot's own Filters card, which affects only that pivot.

### 4. Mixed practice
- Standard Class brings the most sales (59% of the total).
- Consumer customers buying Technology earn the most profit

- # Dynamic Arrays & Multi-Criteria Analysis on Retail Sales Data

## Business Problem / Objective
Regional and merchandising managers need self-updating reports instead of manual filters and pivot rebuilds: loss-making orders, top customers and products, regional profitability, and sales by region and category. Objective: build formula-driven exception reports and rankings on the Superstore retail dataset (9,993 order lines, 2011-2014, 793 customers, 49 states).

## Tools & Functions Used
Google Sheets: `FILTER`, `SORT`, `UNIQUE`, `ARRAY_CONSTRAIN`, `SUMIFS`, `COUNTIFS`, `SUMIF`, `ARRAYFORMULA`, `QUERY`, `IFERROR`, `DATE`, `YEAR`, array literals `{ }` for stacking headers and joining columns.

## Day 6: Dynamic arrays and multi-criteria formulas (Google Sheets)

**Workbook:** `Day-6`, tabs Lesson-1(Q1) to Lesson-5
**Data:** Superstore, 9,993 rows

### Business questions
1. Which orders lose money, and how deep do the losses go?
2. Who are our top customers, products and states, and which ones lose money?
3. How many distinct customers and combinations do we really have?
4. How do sales, profit and margin compare across region, category and year?

### 1. Filter rows with FILTER
- Combined conditions with AND (`*`) and OR (`+`), and put the "no match" message in `IFERROR`, because Sheets `FILTER` has no "if empty" argument.
- 141 Technology orders have a discount above 20% and a negative profit.
- 120 Central orders shipped Same Day.
- 547 orders are Tables or Bookcases.
- 272 orders in 2014 came from Consumer or Corporate customers with sales above 500. The year comes from `YEAR(Order Date)`, because the file has no Year column.
- 100 California orders have sales of at least 1,000. I used `>=`, because "at least" includes the boundary value.

### 2. Rank with SORT and ARRAY_CONSTRAIN
- Top order by sales: Sean Miller, 22,638.48.
- Worst Technology order: a Machines order with a profit of -6,599.98 at a 70% discount.
- For a list sorted by customer A to Z and then by sales high to low, I used one `SORT` with two key pairs. Nesting two sorts lets the outer sort overwrite the inner one.
- The sort column is the position inside the range, not the sheet column letter.

### 3. Count distinct values with UNIQUE
- 49 states, 793 distinct customers (by Customer ID) and 12 Region x Category combinations.
- 693 customers ordered in 2014. I used `COUNTA(UNIQUE(FILTER(...)))`, which filters first and removes duplicates after.
- Only 5 customers appear in a single order line (`exactly_once`).
- I counted combinations with `ROWS`, not `COUNTA`, because `COUNTA` counts cells and doubles the result for two columns.
- Phones (330,007) and Chairs (328,168) are the top Sub-Categories by sales.

### 4. Multi-criteria totals with SUMIFS and COUNTIFS
- West Technology: sales 251,991.83 across 599 rows.
- 586 Consumer rows have a loss and a discount above 30%, with a combined profit of -67,962.
- Central sales in 2013: 147,429.38, using `">="&DATE(2013,1,1)` and `"<="&DATE(2013,12,31)`.
- Built a Region x Category grid from one formula with `$A14` and `B$13`. West Technology matches the single-criterion answer, which confirms the grid.
- West Furniture has the largest Furniture sales (252,613), but its margin is only 4.55%.

### 5. Combined reports: filter, unique, total, sort, top N
- Top 5 customers by total sales: Sean Miller 25,043; Tamara Chand 19,052; Raymond Buch 15,117; Tom Ashbrook 14,596; Adrian Barton 14,474. Ranking order lines instead gave single biggest orders and a different list.
- Top 5 West Sub-Categories by profit: Copiers 19,327; Accessories 16,485; Binders 16,097; Paper 12,119; Phones 9,111.
- Bottom 5 states by profit: Texas -25,729; Ohio -16,959; Pennsylvania -15,560; Illinois -12,608; North Carolina -7,491.
- 2014 profit margin by region: West 17.5%, East 15.6%, South 7.2%, Central 5.1%.
- Top 5 West Sub-Categories by sales: Chairs 101,781; Phones 98,684; Tables 84,754; Storage 70,533; Accessories 61,114.
- `SUMIFS` with a whole list as criteria returned `#VALUE!` in my sheet. I used `SUMIF` for one criterion and `QUERY` for several.

### Tools used
Google Sheets: `FILTER`, `SORT`, `UNIQUE`, `ARRAY_CONSTRAIN`, `SUMIFS`, `COUNTIFS`, `SUMIF`, `QUERY`, `IFERROR`, `DATE`, `YEAR`, array




## **Day 7: Cohort Retention Analysis (Retail / E-Commerce)**

## Business Problem / Objective
Total sales can grow while customers quietly leave. This project measures **how many customers come back after their first purchase**, grouped by the month they joined (cohort), so a retail manager knows when to run retention campaigns.

**Dataset:** Superstore sales, 9,993 order lines, 793 unique customers, Jan 2011 to Dec 2014.


## Methodology
1. **Cohort Month:** found each customer's first order date with `MINIFS`, then converted it to the first day of that month.
2. **Cohort Age:** calculated months between each order and the customer's first order (Age 0 to 47).
3. **Cohort Table:** counted **unique customers** for each Cohort Month and Age with `COUNTUNIQUEIFS` (42 cohorts, Ages 0 to 12).
4. **Retention %:** divided customers at each Age by the cohort's Age 0 size. Future months that have not happened yet were left blank, not 0%.
5. **Visuals:** built a green color-scale heatmap (Ages 1 to 12) and a line chart of average retention by Age.

## Data Quality Checks
- **Cohort lookup error:** The first cohort table showed 1,896 customers at Age 0 but only 793 unique customers exist. Root cause: a lookup range without absolute references (`$`) moved down the rows, so 4,121 order rows had the wrong Cohort Month and 630 customers sat in more than one cohort. Fixed with a direct `MINIFS` on locked ranges. After the fix, the Age 0 total matched exactly: 793.
- **False 1s in the table:** `COUNTA` counted an empty `FILTER` result (`#N/A`) as 1. Replaced with `COUNTUNIQUEIFS`, which returns 0.
- **Validation:** Months Since First Purchase min = 0, max = 47, negative rows = 0.

## Key Findings
| Metric | Result |
|---|---|
| Order lines in a customer's first month | 1,687 (16.88%) |
| Average retention, Month 1 | **6.07%** |
| Average retention, Month 12 | **14.37%** |
| Peak average retention | 15.15% at Month 10 |
| Largest cohort | 2011-09 (68 customers) |
| Best large cohort at Month 12 | 2011-11, 21% (62 customers) |

- Retention does not decline steadily. It rises from about 6% to about 15% around Months 9 to 12, which points to a **yearly buying pattern**.
- Cohorts with 1 to 2 customers (for example 2013-10) show 100% in the heatmap. These are noise and were excluded from conclusions.

## Business Recommendations

1. **Increase Month 1 repeat purchases.** Only 6.07% of new customers order again in their first month, so the store should send a second-order offer in weeks 3 to 4.
2. **Time campaigns for Months 10 to 12.** Average retention rises from about 9.7% (Months 1 to 8) to about 14.4% (Months 9 to 12), so reminder and loyalty offers should go to customers who are 10 months past their first order.
3. **Learn from the best cohort.** The 2011-11 cohort (62 customers) kept 21% of customers at Month 12, so the team should repeat the campaigns and products that brought them in.
4. **Investigate the weakest large cohort.** The 2011-03 cohort (65 customers) had the lowest average retention at 7.18%, so the team should check its acquisition channel, product mix, and discounts.
5. **Report cohort size with every retention %.** Cohorts with 1 to 2 customers can show 100% by chance, so decisions should rely on cohorts with at least 30 customers.

## Tools & Functions Used
Google Sheets: `MINIFS`, `DATE`, `YEAR`, `MONTH`, `DATEDIF`, `COUNTUNIQUEIFS`, `SORT`, `UNIQUE`, `FILTER`, `INDEX/MATCH`, `AVERAGE`, `TRANSPOSE`, `IFERROR`, Conditional Formatting (color scale), Line Chart.


literals `{ }` for headers

# **Day 8: Discount Sensitivity and What-If Modeling (Retail / E-Commerce)**

## **Business Problem / Objective**
Heavy discounts raise sales but can destroy profit. This project builds a what-if model to answer: **"If we cap discounts, how much does profit change, and how safe is it if customers buy less?"**

**Dataset:** Superstore sales, 9,993 order lines. Current Sales ₹22,96,919, Profit ₹2,86,409, Margin 12.47%.


## **Methodology**
1. **Profit model:** inputs for Discount Cap and Volume Change, with outputs for New Sales, New Profit, New Margin and Profit Change. List value was derived as `Sales / (1 − Discount)`, and cost as `Sales − Profit`.
2. **Model check:** with Cap = 100% and Volume = 0%, the model returned today's exact numbers.
3. **One-variable Data Table:** tested caps from 0% to 100%.
4. **Two-variable Data Table:** tested every cap against volume drops from 0% to −100%.
5. **Scenario Manager:** compared Conservative (40%, −5%), Balanced (30%, −10%) and Aggressive (20%, −20%) plans.
6. **Goal Seek:** found the cap needed for a profit target.
7. **Break-even lift:** calculated how much extra volume an extra discount needs to keep today's profit.

**Assumptions:** cost per line stays fixed, only lines above the cap are re-priced, and volume change applies to those lines.

## **Key Findings**
| Metric | Result |
|---|---|
| Lines with discount above 30% | 1,166 lines, total profit **−₹1,25,007** |
| Cap 30%, volume 0% | Profit ₹4,32,855, margin 17.72% (+₹1,46,446) |
| Cap 30%, volume −50% | Profit ₹4,22,135 (a fall of only ₹10,719 from 0% volume) |
| Lowest profit in the whole grid | ₹2,86,409 (today's profit, no combination goes below it) |
| Balanced scenario (30%, −10%) | Profit ₹4,30,711, margin 17.93% |
| Goal Seek: profit target ₹4,00,000 | Cap ≈ 35.8% |
| Break-even volume lift for +5% extra discount | +100% (sales must double) |

- Discounts above 30% lose money overall, so capping them raises profit even when customers buy less.
- Caps of 80% or more change nothing, because the highest discount in the data is 80%.

## **Business Recommendations**
1. **Cap discounts at 30%.** Lines above 30% lose ₹1,25,007 in total, and a 30% cap lifts profit by about ₹1.46 lakh.
2. **Start with the Balanced plan.** It earns ₹4,30,711 and re-prices fewer lines than the Aggressive plan, which lowers the customer risk.
3. **Test before a full rollout.** The model assumes customers do not leave completely, so the cap should be piloted in one region first.
4. **Avoid extra blanket discounts.** A 5% extra discount needs sales to double to keep today's profit.
5. **Track volume monthly.** If volume falls by more than the planned 10%, review the cap again.
   
## **Tools & Functions Used**
Excel: `SUMPRODUCT`, named ranges, Data Table (one and two variables), Scenario Manager, Goal Seek, conditional formatting (color scale), charts.

# Day 09: Executive KPI dashboard (Excel)

**Workbook:** `day-09_executive-kpi-dashboard_excel.xlsx`
**Data:** Superstore, 9,993 order lines (5,009 orders), 2011 to 2014

EXCEL/day-9_executive-kpi-dashboard_excel.xlsx

## Business questions
1. How are sales and profit trending, and when do sales peak?
2. Which categories, regions and states earn profit, and which lose it?

## KPIs
Total Sales, Total Profit, Profit Margin (total profit / total sales), Orders (distinct), Average Order Value, Average Discount, Loss-making lines.

## How to use
Click the Year, Region and Category slicers. Every card and chart updates together (hold Ctrl to select several values).

## Key insights
- Sales grew 52% from 483,966 (2011) to 733,947 (2014); overall margin is 12.5%.
- Technology (145,455) and Office Supplies (122,491) earn most of the profit. Furniture earns 18,463, a 2.5% margin.
- West has the best margin (14.9%), Central the weakest (7.9%).
- Texas and Pennsylvania are top 5 states by sales but bottom 5 by profit.

## Recommendation
Review Furniture pricing and discounting in Central and Texas. Pilot a 30% discount cap (see Day 9). Limitation: 2011 to 2014 data only.

## Tools used
Excel 2019: Pivot tables, pivot charts, slicers, GETPIVOTDATA, helper columns, conditional formatting




# Day 10: Power Query (Excel)

**Workbook:** `day-10_power-query_excel.xlsx`
**Data:** messy orders file (1,030 rows), four yearly sales files (9,993 rows in total), a returns file (400 orders) and a region-manager list

## Business questions
1. Can I clean messy retail data once and refresh it automatically?
2. How many order lines and how much revenue are affected by returns?
3. Which region has the most loss-making lines?

## 1. Basics
- Loaded the messy CSV: 1,030 rows and 14 columns, with 10 blank rows.
- `region` had 21 distinct values before cleaning: 20 messy spellings of the 4 regions, plus the blank rows.
- Typed a word into the loaded table and refreshed. It disappeared, because refresh replays the query from the CSV. Changes belong in the query, not in the loaded table.

## 2. Cleaning
- Removed blank rows (1,030 to 1,020), trimmed spaces and capitalised names and regions. Regions fell to 4 values and customer names dropped from 667 to 538.
- Converted sales typed as text (such as $1,234.56) to numbers: total sales 229,935.87 on the 1,020 rows.
- Replaced 15 `N/A` profits with null, because a missing profit is unknown, not zero.
- Converted text dates (09-11-2013) with the English (United Kingdom) locale, so 9 November is not read as 11 September.
- Removed duplicates last, after the text was consistent: 1,020 rows became 1,000, with total sales of 223,828.00 and 538 customers placing 913 orders.

## 3. Reshaping and calculating
- Added `profit_margin`, `result` and `year` columns. Result counts: Profit 810, Loss 175, Unknown 15.
- Rows by year: 2011 = 204, 2012 = 212, 2013 = 263, 2014 = 321.
- Group By region (sales, rows): Central 57,180.21 (229), East 55,739.65 (269), South 34,878.56 (162), West 76,029.58 (340).
- Central has the most loss-making lines (74 of 229, about 32%), while West has 35 of 340 (about 10%).

## 4. Append and merge
- Appended the four yearly files: 9,993 rows and total sales 2,296,919.49.
- Left-merged returns on `order_id`: 805 lines (400 orders) were returned. That is 8.06% of lines and 189,693.07 of sales (8.26%). Damaged items account for 242 lines.
- A Left Anti merge gave the 9,188 lines that were never returned.
- Merged region managers: Anita Rao (Central) 501,239.89, Rahul Mehta (East) 678,499.87, Sara Khan (South) 391,721.90, Vikram Shah (West) 725,457.82.

## 5. Refreshable pipeline
- Built a chain: the CSV, then a `Clean_Orders` query, then a `Region_Summary` query, then a pivot table. The file path is stored in a `FilePath` parameter.
- Refresh test: five new rows of 100.00 sales each gave 1,005 rows and total sales of 224,328.00 after Refresh All, with no manual cleaning. Removing the rows restored 1,000 rows and 223,828.00.

## Key takeaways
- Order matters in cleaning: trim and fix capitals before removing duplicates, or near-duplicates survive.
- A left merge must keep the row count unchanged. Check it every time.
- Never edit the loaded table by hand. Change the query.

## Tools used
Excel 2019: Power Query (Get and Transform), Remove Blank Rows, Trim, Capitalize Each Word, Replace Values and Replace Errors, Change Type with Locale, Remove Duplicates, Custom and Conditional columns, Group By, Append, Merge (Left Outer and Left Anti), Query Dependencies, parameters, Advanced Editor (M), pivot table
