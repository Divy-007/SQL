# SQL Assignments Repository

This repository contains SQL practice assignments and a full schema/data setup script for a sample insurance domain (`claims_system` and `policy_system`).

## Repository Contents

- `build_wardown_schema_and_data.sql` – creates schemas, tables, constraints, and seed data for the Wardown sample database.
- `assignment2.sql` – filtering with `LIKE`, `IN`, `BETWEEN`, and `EXISTS`.
- `assignment3.sql` – comparison operators and date-based filtering.
- `assignment6.sql` – `INNER JOIN`, `LEFT JOIN`, and `FULL JOIN` exercises.
- `assignment7.sql` – aggregation with `SUM`, `AVG`, `GROUP BY`, `HAVING`, and ordering.
- `assignment8.sql` – string/date/null handling and expression-based transformations.
- `assignment9.sql` – additional query practice (grouping/filtering tasks).
- `assignment10.sql` – advanced assignment queries.
- `subquery.sql` – standalone subquery examples.

## Prerequisites

- PostgreSQL (recommended: v13+)
- `psql` command-line client

## Quick Start

1. Create a local database (example):

   ```bash
   createdb wardown
   ```

2. Load schema and sample data:

   ```bash
   psql -d wardown -f build_wardown_schema_and_data.sql
   ```

3. Run any assignment file:

   ```bash
   psql -d wardown -f assignment2.sql
   ```

## Notes

- Most assignment queries target the `claims_system` schema.
- Some files are learning worksheets and may include comments, intermediate queries, or formatting inconsistencies.
- If a query fails, confirm the schema was loaded successfully and table names match your PostgreSQL version/settings.

## Suggested Learning Flow

1. Initialize the database with `build_wardown_schema_and_data.sql`.
2. Run assignments in order (`assignment2` → `assignment10`).
3. Review `subquery.sql` after core assignment practice.