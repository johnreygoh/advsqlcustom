-- Topic 9.2 | Example 2: Filtered Index for Selective Subsets
USE AdventureWorks2022;
CREATE NONCLUSTERED INDEX IX_SalesOrderHeader_OnlineOnly
ON Sales.SalesOrderHeader (SalesOrderID, TotalDue) WHERE OnlineOrderFlag = 1;
