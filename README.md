# Irish Property Market SQL Analysis

**Author:** Akshaya Ramprasad  
**Dataset:** Irish Property Price Register (PPR) — 600,000+ real residential property transactions across Ireland from 2010 to present  
**Source:** [propertypriceregister.ie](https://www.propertypriceregister.ie)  
**Tools:** SQL (SQLite / PostgreSQL compatible), Python (data prep)

---

## Project Overview

This project demonstrates end-to-end SQL analytical capability using a real-world Irish government dataset. The analysis covers property market trends, price distributions, county-level comparisons, time-series analysis, and market share calculations — the kind of analytical work performed daily in data analyst, reporting analyst, and business intelligence roles.

All queries are written to be database-agnostic and compatible with SQLite, PostgreSQL, and most modern SQL engines.

---

## Dataset Schema

```
Table: property_sales
- date_of_sale       DATE
- address            TEXT
- county             TEXT
- eircode            TEXT
- price              NUMERIC
- not_full_market_price  TEXT  (Y/N)
- vat_exclusive      TEXT  (Y/N)
- description        TEXT  (New / Second-Hand)
- property_size      TEXT
```

---

## Queries

| # | Query | Skill Demonstrated |
|---|-------|-------------------|
| 01 | Total sales count and average price by county | GROUP BY, aggregation, ORDER BY |
| 02 | Year-on-year transaction volume | EXTRACT, date functions, GROUP BY |
| 03 | Monthly price trend for Dublin 2023-2024 | Date filtering, time-series |
| 04 | Top 10 most expensive counties by median price | Subquery, PERCENTILE |
| 05 | New vs second-hand property price comparison | CASE WHEN, conditional aggregation |
| 06 | Year-over-year price change per county | LAG window function |
| 07 | Running total of sales value by month | SUM OVER, cumulative window |
| 08 | County market share of total national sales | Percentage calculation, subquery |
| 09 | Properties sold above €500k — county breakdown | Filtering, percentage of total |
| 10 | Rank counties by average price using DENSE_RANK | Window function ranking |
| 11 | Price band distribution nationally | CASE WHEN bucketing |
| 12 | Quarter-on-quarter growth in Dublin | CTE, LAG, percentage change |
| 13 | Counties with fastest price growth 2020-2024 | CTE, multi-year comparison |
| 14 | Full market vs non-full market price analysis | Multi-condition filtering |
| 15 | Executive summary — key national metrics in one query | CTE chaining, multiple aggregations |

---

## Skills Demonstrated

- Aggregation and grouping (COUNT, SUM, AVG, MIN, MAX)
- Date functions and time-series analysis
- Window functions (LAG, LEAD, RANK, DENSE_RANK, SUM OVER, ROW_NUMBER)
- Common Table Expressions (CTEs)
- Subqueries and derived tables
- CASE WHEN conditional logic
- Percentage and ratio calculations
- Multi-table style analysis on a single large dataset
- Query optimisation and readability

---

## How to Run

1. Download the PPR dataset from [propertypriceregister.ie](https://www.propertypriceregister.ie)
2. Load into SQLite using the provided `setup.py` script
3. Run any query file directly against the database

```bash
python setup.py          # loads CSV into SQLite database
sqlite3 ppr.db < queries/01_sales_by_county.sql
```

---

*Part of Akshaya Ramprasad's data analytics portfolio. See also: [Power BI Dashboard](#) | [Python EDA](#) | [End-to-End Case Study](#)*
