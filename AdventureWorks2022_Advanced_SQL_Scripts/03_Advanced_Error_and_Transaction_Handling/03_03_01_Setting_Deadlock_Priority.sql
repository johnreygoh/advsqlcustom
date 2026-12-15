-- Topic 3.3 | Example 1: Setting Victim Priority (SET DEADLOCK_PRIORITY)
USE AdventureWorks2022;
SET DEADLOCK_PRIORITY LOW;
SELECT ProductID, SUM(OrderQty) AS TotalSold FROM Sales.SalesOrderDetail GROUP BY ProductID;
SET DEADLOCK_PRIORITY NORMAL;
