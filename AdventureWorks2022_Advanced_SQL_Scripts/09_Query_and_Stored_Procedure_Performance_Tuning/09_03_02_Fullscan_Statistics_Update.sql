-- Topic 9.3 | Example 2: Full-Scan Statistics Update for Skewed Columns
USE AdventureWorks2022;
UPDATE STATISTICS Sales.SalesOrderDetail IX_SalesOrderDetail_ProductID WITH FULLSCAN;
