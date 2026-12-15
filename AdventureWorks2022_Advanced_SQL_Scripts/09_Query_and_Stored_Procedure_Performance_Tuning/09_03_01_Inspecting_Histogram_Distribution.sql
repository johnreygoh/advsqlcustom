-- Topic 9.3 | Example 1: Inspecting Histogram Distribution (DBCC SHOW_STATISTICS)
USE AdventureWorks2022;
DBCC SHOW_STATISTICS ('Sales.SalesOrderDetail', 'IX_SalesOrderDetail_ProductID') WITH HISTOGRAM;
