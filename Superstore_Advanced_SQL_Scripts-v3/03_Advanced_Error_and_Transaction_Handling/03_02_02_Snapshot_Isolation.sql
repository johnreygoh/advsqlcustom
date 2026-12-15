-- Topic 3.2 | Example 2: Snapshot Isolation for Non-Blocking Reads
USE Superstore;
SET TRANSACTION ISOLATION LEVEL SNAPSHOT;
BEGIN TRANSACTION;
    SELECT Region, COUNT(*) AS OrderLines, SUM(Sales) AS TotalSales FROM dbo.Orders GROUP BY Region;
COMMIT TRANSACTION;
