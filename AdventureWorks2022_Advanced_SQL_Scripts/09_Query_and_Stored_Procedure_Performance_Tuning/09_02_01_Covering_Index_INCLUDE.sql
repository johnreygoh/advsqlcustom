-- Topic 9.2 | Example 1: Covering Index with INCLUDE Columns
USE AdventureWorks2022;
CREATE NONCLUSTERED INDEX IX_SalesOrderHeader_OrderDate_Cover
ON Sales.SalesOrderHeader (OrderDate) INCLUDE (CustomerID, SubTotal, TotalDue);
