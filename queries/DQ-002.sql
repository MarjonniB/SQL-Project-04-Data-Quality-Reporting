/*
Project: Northstar Data Quality & Reporting
Ticket: DQ-002
Title: Potential overlap between live and archived
Author: Marjonni
Date: 12/2/2026

Stakeholder: Finance
Business Problem: Finance is concerned that the same order may appear in both systems and be counted twice.
Business Objective / Questions: Which distinct order IDs appear in both systems? How many overlap? What should Finance verify before treating them as duplicates?

*/

USE SalesDB;

/*
-- Solution
User INTERSECT method to return only common rows with the Order ID's from Orders and OrdersArchive

-- Validation OrderID 1 through 7 were common OrderIDs identified out of 20 records. 
-- Records returned: 7 records returned
-- Observations (facts supported by results): Out of the 20 records, 7 Order IDs were identified to be common rows resulting in 7 overlapping orders between Orders and OrdersArchived. 
-- Business impact: 
-- Limitations / unknowns: 
-- Recommended next step:
-- Acceptance criteria met:
*/

SELECT OrderID

FROM Sales.Orders


INTERSECT


SELECT OrderID

FROM Sales.OrdersArchive