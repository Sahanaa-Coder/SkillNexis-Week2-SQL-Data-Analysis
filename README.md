# SkillNexis Internship — Week 2: SQL for Data Analysis

## Project objectives

- Load the supplied 200-row sales CSV into a local SQLite database.
- Practice SQL filtering, sorting, aggregation, customer analysis, joins, subqueries, and conditional logic.
- Validate the analysis against the source dataset.

## Project structure

```text
SkillNexis_Week2_SQL/
├── dataset/
│   └── sales_data.csv
├── sql/
│   ├── 01_basic_queries.sql
│   ├── 02_aggregations.sql
│   ├── 03_customer_analysis.sql
│   └── 04_advanced_queries.sql
├── database/
│   └── sales.db
├── import_data.py
└── README.md
```

## Tools

- Python 3
- pandas for CSV reading and SQL result display
- SQLite for the local database and query execution

## Dataset and schema

The CSV contains 200 records and 10 columns:

| Column | CSV / SQLite type | Meaning |
| --- | --- | --- |
| `order_id` | integer / INTEGER | Order identifier |
| `customer_name` | string / TEXT | Customer name |
| `order_date` | string / TEXT | Order date in `YYYY-MM-DD` form |
| `category` | string / TEXT | Product category |
| `sub_category` | string / TEXT | Product subcategory |
| `product_name` | string / TEXT | Product name |
| `quantity` | integer / INTEGER | Units in the order |
| `unit_price` | integer / INTEGER | Price per unit |
| `total_price` | integer / INTEGER | Order total |
| `region` | string / TEXT | Sales region |

The imported table is named `sales`. The database started as an empty file, so importing creates this table from the CSV columns and inferred data types; no pre-existing table schema was replaced. Dates remain text because the source CSV represents them as strings. The import script replaces the `sales` table on each run so the database reflects the current CSV.

CSV inspection found no missing values and 200 distinct order IDs. There are also 200 distinct customers, each appearing on one order. Consequently, customer spending equals that customer's one order total in this dataset.

## Methodology

1. Read the CSV and inspect its row count, columns, and inferred data types.
2. Load all rows into SQLite table `sales` using `import_data.py`.
3. Check that the SQLite row count equals the CSV row count.
4. Run all SQL statements in the four scripts and compare key aggregates with calculations from the source CSV.

## SQL concepts covered

- `SELECT`, `WHERE`, `ORDER BY`, `MIN`, and `MAX`
- `COUNT`, `SUM`, `AVG`, and `GROUP BY`
- `HAVING` and a nested subquery for above-average customer spending
- `JOIN` to combine orders with per-customer aggregate spending
- `CASE` expressions to classify order and category revenue

## Verified key findings

| Metric | Result |
| --- | ---: |
| Imported orders | 200 |
| Total revenue | 2,420,107 |
| Average order value | 12,100.535 |

Revenue by category:

| Category | Revenue |
| --- | ---: |
| Furniture | 714,399 |
| Grocery | 672,147 |
| Electronics | 549,302 |
| Clothing | 484,259 |

Revenue by region:

| Region | Revenue |
| --- | ---: |
| South | 808,651 |
| East | 619,250 |
| West | 599,367 |
| North | 392,839 |

Top 10 customers by spending:

| Customer | Spending |
| --- | ---: |
| Lynn Garrison | 47,940 |
| Debbie Turner | 44,990 |
| Megan Charles | 44,620 |
| Michelle Beltran | 42,471 |
| Rick Sanford | 41,211 |
| Patrick Watson | 37,680 |
| Christopher Meyer | 37,320 |
| Todd Barnes | 36,152 |
| Stephanie Martinez | 34,576 |
| Kimberly Alvarado | 31,752 |

All figures above were calculated from the supplied CSV and are verified by the SQL scripts.

## Run instructions

Open a terminal in the project directory and run:

```powershell
python import_data.py
```

This creates or refreshes `database/sales.db`, loads the `sales` table, and prints the imported row count and a five-row sample. To execute the SQL scripts, open `database/sales.db` with a SQLite client (for example, the SQLite CLI or a SQLite extension for VS Code) and execute the scripts in `sql/` in order. The scripts use SQLite-compatible SQL.

# Author - SAHANAA M R
Developed as a part of SkillNexis Internship
