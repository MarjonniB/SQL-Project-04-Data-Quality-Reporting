# Northstar Retail — SQL Project 04: Data Quality & Reporting


A simulated Sales Operations analytics project demonstrating SQL set operators, string functions, date and time functions, and data reconciliation using SQL Server.

**Status:** In progress — DQ-001 merged; nine remaining investigations. See GitHub Issues for live progress.

## Business scenario

Northstar's Sales Operations department is preparing year-end reporting. The analyst must reconcile current and archived orders, standardize customer and employee information, and produce reusable date-based reports. All queries are read-only. Starting with DQ-002, assignments are stakeholder-driven investigations: identify the business problem, answer the business questions with SQL evidence, explain limitations and recommend a practical next step. Scenarios are fictional and do not assert actual defects in the training dataset.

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
| [DQ-002](https://github.com/MarjonniB/SQL-Project-04-Data-Quality-Reporting/issues/2) | Potential overlap between live and archived orders | SET operators |
| [DQ-003](https://github.com/MarjonniB/SQL-Project-04-Data-Quality-Reporting/issues/3) | Investigate gaps in order archiving | SET operators |
| [DQ-004](https://github.com/MarjonniB/SQL-Project-04-Data-Quality-Reporting/issues/4) | Investigate inconsistent customer names | String functions |
| [DQ-005](https://github.com/MarjonniB/SQL-Project-04-Data-Quality-Reporting/issues/5) | Assess product catalog naming standards | String functions |
| [DQ-006](https://github.com/MarjonniB/SQL-Project-04-Data-Quality-Reporting/issues/6) | Assess employee username conflicts | String functions |
| [DQ-007](https://github.com/MarjonniB/SQL-Project-04-Data-Quality-Reporting/issues/7) | Resolve inconsistent sales reporting periods | Date and time |
| [DQ-008](https://github.com/MarjonniB/SQL-Project-04-Data-Quality-Reporting/issues/8) | Investigate shipping delay complaints | Date and time |
| [DQ-009](https://github.com/MarjonniB/SQL-Project-04-Data-Quality-Reporting/issues/9) | Resolve inconsistent monthly financial reporting boundaries | Date and time |
| [DQ-010](https://github.com/MarjonniB/SQL-Project-04-Data-Quality-Reporting/issues/10) | Build a trustworthy historical customer sales report | Combined challenge |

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
4. Validate the results with row counts, comparisons or sample checks; answer the stakeholder's business questions.
   - Observation: what the evidence shows, ideally quantified.
   - Business impact: why the finding matters, distinguishing possible impact from confirmed fact.
   - Limitation: what the available data cannot establish.
   - Recommendation: a proportionate next step, or explain why none is warranted.
   Manual inspection and counts are acceptable at this learning stage.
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

Stakeholder:
Business Problem:
Business Objective / Questions:

*/

USE SalesDB;

-- Solution


-- Validation
-- Records returned:
-- Observations (facts supported by results):
-- Business impact:
-- Limitations / unknowns:
-- Recommended next step:
-- Acceptance criteria met:
```

## Definition of done

- [ ] All ten queries execute successfully.
- [ ] Results are validated and documented.
- [ ] Stakeholder questions are answered with evidence and limitations; recommendations are supported by the findings.
- [ ] SQL code is readable and consistently formatted.
- [ ] All ten issues are closed after review.
- [ ] README is updated with actual project findings.

## Findings

### DQ-001 — Consolidate order records

Learner-reported validation: UNION ALL returned 20 rows and UNION returned 17; three identical result rows (15% of the combined rows) were removed across the four selected columns. This does not establish which source contained duplicates or whether sales were overstated. See [merged pull request #11](https://github.com/MarjonniB/SQL-Project-04-Data-Quality-Reporting/pull/11). Remaining findings are pending investigation.
