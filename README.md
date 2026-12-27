# Café Vibe SQL — Custom Order & Persona Analytics (Oracle 10g)

A normalized relational database project built for fresher SQL interviews and portfolio review. It models a custom café menu organized around persona tags (**Baddie**, **Gen-Z**, **Old School**, and **Old-Fashioned**), add-ons, loyalty points, and order receipts.

## Schema Overview
- `cafe_customers` — Customer profiles, unique phone numbers, and loyalty point balances (`CHECK` constraint).
- `cafe_menu` — Menu items with category and `vibe_tag` constraints plus base pricing.
- `cafe_addons` — Optional add-ons and extra charges.
- `cafe_orders` — Order transactions referencing customers, menu items, add-ons, quantity, and date.

## Project Files
- `01_schema_ddl.sql` — Table definitions, primary/foreign keys, `UNIQUE`, and `CHECK` constraints.
- `02_seed_dml.sql` — Sample customers, persona-tagged menu items, add-ons, orders, and `COMMIT`.
- `03_analytics_queries.sql` — 10 analytical queries (multi-table `JOIN`s, `GROUP BY`/`HAVING`, `CASE`, scalar subquery, `LEFT JOIN`, `ROWNUM` top-N, `DENSE_RANK`, daily trend) and the `v_cafe_receipts` view.

## Oracle 10g Setup Notes
- Tested in SQL*Plus on **Oracle Database 10g Enterprise Edition** inside a dedicated schema (`tasmiya23`).
- Creating views requires `GRANT CREATE VIEW TO tasmiya23;` from `SYSTEM` prior to running `CREATE OR REPLACE VIEW`.