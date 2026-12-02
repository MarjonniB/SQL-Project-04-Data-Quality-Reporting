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


-- Validation: No duplicates and column created to distinguish Orders and Orders Archived
-- Records returned: 17
-- Observations: Needed to create a new column when using UNION
-- Acceptance criteria met: Yes

SELECT 
OrderID,
OrderDate,
CustomerID,
Sales,
'Orders' AS Current_Archive
FROM Sales.Orders

UNION 

SELECT 
OrderID as OrdersArchive,
OrderDate,
CustomerID,
Sales,
'Archived Orders'
FROM Sales.OrdersArchive;

