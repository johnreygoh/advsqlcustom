-- Topic 9.1 | Example 1: Capturing Actual I/O & Execution Statistics
USE AdventureWorks2022;
SET STATISTICS IO, TIME ON;
SELECT h.SalesOrderID, c.AccountNumber, h.TotalDue
FROM Sales.SalesOrderHeader h INNER JOIN Sales.Customer c ON h.CustomerID = c.CustomerID
WHERE h.OrderDate >= '2014-01-01';
SET STATISTICS IO, TIME OFF;
