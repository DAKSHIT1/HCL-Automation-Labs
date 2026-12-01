# HCL Training – SQL Assessment 3 (`SQL-Assessment-3`)

## Student Details
- **Name:** Katakam Dakshit
- **Student ID:** <YOUR_STUDENT_ID>
- **Date:** 01/12/2026 (December 1, 2026)
- **Database & Version:** MySQL <YOUR_MYSQL_VERSION>

## How to Create the Database and Run the Scripts
1. Open MySQL Workbench and connect to your local MySQL server.
2. Run `database/01_create_tables.sql` to create the `hcl_sql_assessment` database and tables (`Department`, `Employee`, `Project`).
3. Run `database/02_insert_sample_data.sql` to populate the sample records and verify rows.
4. Execute the query scripts in `queries/` (`03_crud_queries.sql`, `04_joins_aggregations.sql`, `05_views_indexes_constraints.sql`, and `06_transactions.sql`) in order.

## Repository Structure & File Descriptions
- `database/01_create_tables.sql`: Creates `hcl_sql_assessment` and defines `Department`, `Employee`, and `Project` tables with primary keys, foreign keys, `NOT NULL`, `UNIQUE`, and `CHECK` constraints.
- `database/02_insert_sample_data.sql`: Inserts sample rows into `Department`, `Employee`, and `Project` and runs `SELECT *` verification queries.
- `queries/03_crud_queries.sql`: Covers CRUD operations (`INSERT`, `UPDATE`, `DELETE`) and filtering (`SELECT` with `WHERE`, `IN`, `BETWEEN`, `LIKE`, and `IS NULL`).
- `queries/04_joins_aggregations.sql`: Covers `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`, `UNION` (MySQL equivalent of `FULL OUTER JOIN`), `GROUP BY`, `HAVING`, `COUNT`, `AVG`, `MAX`, `MIN`, and `SUM`.
- `queries/05_views_indexes_constraints.sql`: Creates the `HighSalaryEmployees` view, indexes `Employee(City)`, and demonstrates key and cascading constraints.
- `queries/06_transactions.sql`: Demonstrates `START TRANSACTION`, `COMMIT`, and `ROLLBACK` on sample account balances.
- `ai-validation/07_ai_generated_sql_validation.md`: Documents AI-generated SQL queries, identified issues (`GROUP BY`, `LEFT JOIN`), corrected queries, and validation checks.
- `screenshots/`: Contains execution screenshots (`table_creation.png`, `query_execution.png`, `joins_aggregations.png`).

## Execution Evidence & Screenshots
- **Table Creation & Setup:** `screenshots/table_creation.png`
- **CRUD & Filtering Queries:** `screenshots/query_execution.png`
- **Joins & Aggregations:** `screenshots/joins_aggregations.png`

## AI-Generated SQL Summary & Validation
- Checked table/column names, join keys, `NULL` behavior, and `GROUP BY` clauses against the `hcl_sql_assessment` schema.
- Fixed missing `GROUP BY` on aggregate queries and switched `INNER JOIN` to `LEFT JOIN` where unmatched departments had to stay visible. Full details are in `ai-validation/07_ai_generated_sql_validation.md`.