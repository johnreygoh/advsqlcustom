-- Topic 12.3 | Example 2: Generating an Executive Summary Sign-Off Snapshot
USE AdventureWorks2022;
SELECT DB_NAME() AS DatabaseName,
       (SELECT COUNT(*) FROM Sales.SalesOrderHeader) AS TotalOrders,
       (SELECT COUNT(*) FROM Production.Product) AS TotalProducts,
       SYSUTCDATETIME() AS VerifiedAtUTC;
