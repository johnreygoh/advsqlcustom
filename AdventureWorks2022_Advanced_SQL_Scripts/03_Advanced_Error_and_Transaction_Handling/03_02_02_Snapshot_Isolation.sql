-- Topic 3.2 | Example 2: Snapshot Isolation for Non-Blocking Reads
USE AdventureWorks2022;
SET TRANSACTION ISOLATION LEVEL SNAPSHOT;
BEGIN TRANSACTION;
    SELECT COUNT(*) AS OpenOrders, SUM(TotalDue) AS TotalValue FROM Sales.SalesOrderHeader;
COMMIT TRANSACTION;
