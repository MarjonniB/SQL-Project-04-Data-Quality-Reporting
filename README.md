# Northstar Retail — SQL Project 04: Data Quality & Reporting

TEST
A simulated Sales Operations analytics project demonstrating SQL set operators, string functions, date and time functions, and data reconciliation using SQL Server.

**Status:** In progress — 0 of 10 tasks completed at initialization.

## Business scenario

Northstar's Sales Operations department is preparing year-end reporting. The analyst must reconcile current and archived orders, standardize customer and employee information, and produce reusable date-based reports. All queries are read-only.

## Environment and data source

- Microsoft SQL Server / SQL Server Management Studio (SSMS)
- Database: `SalesDB`
- Training dataset: [Data with Baraa](https://www.datawithbaraa.com/) — not actual Northstar business data.
- Tables: `Sales.Customers`, `Sales.Employees`, `Sales.Orders`, `Sales.OrdersArchive`, `Sales.Products`.
- Confirm local schema and SQL Server version before running queries. DATETRUNC requires SQL Server 2022 or newer.

## Skills practiced

- SET operators: UNION, UNION ALL, INTERSECT, EXCEPT
- String functions: TRIM, CONCAT, UPPER, LOWER, LEN, LEFT
- Date and time: YEAR, MONTH, DATENAME, DATEPART, DATEDIFF, DATEADD, EOMONTH, DATETRUNC
- JOINs, filtering, sorting, result validation and GitHub pull requests

## Project backlog

| Ticket | Business request | Focus |
| --- | --- | --- |
| [DQ-001](https://github.com/MarjonniB/SQL-Project-04-Data-Quality-Reporting/issues/1) | Consolidate order records | SET operators |
| [DQ-002](https://github.com/MarjonniB/SQL-Project-04-Data-Quality-Reporting/issues/2) | Identify overlapping orders | SET operators |
| [DQ-003](https://github.com/MarjonniB/SQL-Project-04-Data-Quality-Reporting/issues/3) | Identify unarchived orders | SET operators |
| [DQ-004](https://github.com/MarjonniB/SQL-Project-04-Data-Quality-Reporting/issues/4) | Standardize customer names | String functions |
| [DQ-005](https://github.com/MarjonniB/SQL-Project-04-Data-Quality-Reporting/issues/5) | Audit product descriptions | String functions |
| [DQ-006](https://github.com/MarjonniB/SQL-Project-04-Data-Quality-Reporting/issues/6) | Generate employee usernames | String functions |
| [DQ-007](https://github.com/MarjonniB/SQL-Project-04-Data-Quality-Reporting/issues/7) | Create a sales reporting calendar | Date and time |
| [DQ-008](https://github.com/MarjonniB/SQL-Project-04-Data-Quality-Reporting/issues/8) | Analyze shipping turnaround | Date and time |
| [DQ-009](https://github.com/MarjonniB/SQL-Project-04-Data-Quality-Reporting/issues/9) | Generate monthly reporting boundaries | Date and time |
| [DQ-010](https://github.com/MarjonniB/SQL-Project-04-Data-Quality-Reporting/issues/10) | Historical customer sales report | Combined challenge |

See the [Issues tab](https://github.com/MarjonniB/SQL-Project-04-Data-Quality-Reporting/issues) for current progress and full acceptance criteria.

## Planned repository structure

```text
README.md
queries/
  DQ-001.sql through DQ-010.sql
documentation/
  validation.md
```

Solution files will be added as tasks are completed.

## Workflow

1. Review the assigned issue and acceptance criteria.
2. Create a branch, e.g. `feature/DQ-001`.
3. Write and run the query independently in SSMS.
4. Record row counts, observations and validation checks.
5. Commit the SQL file and open a pull request referencing the issue (e.g. Closes #1).
6. Review, merge and close the issue.

## SQL documentation template

```sql
/*
Project: Northstar Data Quality & Reporting
Ticket: DQ-001
Title: Consolidate Order Records
Author:
Date:

Business Objective:

*/

USE SalesDB;

-- Solution


-- Validation
-- Records returned:
-- Observations:
-- Acceptance criteria met:
```

## Definition of done

- [ ] All ten queries execute successfully.
- [ ] Results are validated and documented.
- [ ] SQL code is readable and consistently formatted.
- [ ] All ten issues are closed after review.
- [ ] README is updated with actual project findings.

## Findings

Pending completion. No query results or business findings have been claimed yet.
