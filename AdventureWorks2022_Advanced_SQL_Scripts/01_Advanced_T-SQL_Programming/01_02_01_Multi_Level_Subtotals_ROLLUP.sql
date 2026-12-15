-- Topic 1.2 | Example 1: Multi-Level Subtotals (ROLLUP)
USE AdventureWorks2022;
SELECT TerritoryID, YEAR(OrderDate) AS OrderYear, SUM(TotalDue) AS Revenue
FROM Sales.SalesOrderHeader
GROUP BY ROLLUP (TerritoryID, YEAR(OrderDate));
