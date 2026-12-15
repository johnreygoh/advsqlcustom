-- Topic 1.1 | Example 2: Customer Cumulative Spend (ROWS UNBOUNDED PRECEDING)
USE AdventureWorks2022;
SELECT CustomerID, SalesOrderID, OrderDate, TotalDue,
       SUM(TotalDue) OVER (PARTITION BY CustomerID ORDER BY OrderDate, SalesOrderID
                           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS RunningTotal
FROM Sales.SalesOrderHeader WHERE CustomerID = 29825;
