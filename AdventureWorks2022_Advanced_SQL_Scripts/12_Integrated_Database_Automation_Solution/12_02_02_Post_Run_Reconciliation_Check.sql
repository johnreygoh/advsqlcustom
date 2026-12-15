-- Topic 12.2 | Example 2: Post-Run Reconciliation Check
USE AdventureWorks2022;
SELECT COUNT(*) AS OrphanedDetails
FROM Sales.SalesOrderDetail d
LEFT JOIN Sales.SalesOrderHeader h ON d.SalesOrderID = h.SalesOrderID
WHERE h.SalesOrderID IS NULL;
