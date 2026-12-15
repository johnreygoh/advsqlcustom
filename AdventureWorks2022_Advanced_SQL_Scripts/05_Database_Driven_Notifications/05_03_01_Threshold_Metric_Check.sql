-- Topic 5.3 | Example 1: Threshold Metric Check Query
USE AdventureWorks2022;
SELECT SalesOrderID, CustomerID, TotalDue, OrderDate
FROM Sales.SalesOrderHeader WHERE TotalDue > 100000 AND Status = 1;
