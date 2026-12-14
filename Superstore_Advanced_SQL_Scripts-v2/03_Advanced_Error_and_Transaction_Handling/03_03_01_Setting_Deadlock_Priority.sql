-- Topic 3.3 | Example 1: Setting Victim Priority (SET DEADLOCK_PRIORITY)
USE Superstore;
SET DEADLOCK_PRIORITY LOW;
SELECT [Sub-Category], SUM(Sales) AS TotalSales, SUM(Profit) AS TotalProfit FROM dbo.Orders GROUP BY [Sub-Category];
SET DEADLOCK_PRIORITY NORMAL;
