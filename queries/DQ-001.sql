/*
Project: Northstar Data Quality & Reporting
Ticket: DQ-001
Title: Consolidate Order Records
Author: Marjonni Brown
Date: 11/30/2026

Business Objective: Combine current and archived orders into a list of OrderID, OrderDate, CustomerID and Sales, removing identical result rows.

*/

USE SalesDB;

-- Solution: Use UNION to combine both Orders and Orders Archive with the same criteria with creating a column to distinguish rows with duplicate Order ID's


-- Validation: Columns OrderID, OrderDate, CustomerID, and Sales were createad with 3 duplicates removed resulting in 17 records total.
-- Records returned: 17
-- Observations: Needed to create a new column when using UNION
-- Acceptance criteria met: Yes

SELECT 
OrderID,
OrderDate,
CustomerID,
Sales
FROM Sales.Orders

UNION 

SELECT 
OrderID,
OrderDate,
CustomerID,
Sales
FROM Sales.OrdersArchive;


SELECT 
OrderID,
OrderDate,
CustomerID,
Sales
FROM Sales.Orders

UNION ALL

SELECT 
OrderID,
OrderDate,
CustomerID,
Sales
FROM Sales.OrdersArchive;


-- Solution: Use UNION to consolidate current and archived orders while removing identical rows.

-- Validation
-- UNION ALL records: 20
-- UNION records: 17
-- Identical rows removed: 3
-- Observations: UNION removed 15% of the combined result rows because they were identical across all four selected columns.
-- Acceptance criteria met: Yes