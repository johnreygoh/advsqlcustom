-- Topic 12.2 | Example 1: Batched Historical Order Archival
USE AdventureWorks2022;
SELECT TOP 0 * INTO dbo.SalesOrderHeader_Archive FROM Sales.SalesOrderHeader;
INSERT INTO dbo.SalesOrderHeader_Archive
SELECT TOP (1000) * FROM Sales.SalesOrderHeader WHERE OrderDate < '2012-01-01';
