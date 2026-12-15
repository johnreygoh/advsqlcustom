-- Topic 1.1 | Example 1: Territory Sales Ranking (DENSE_RANK)
USE AdventureWorks2022;
SELECT TerritoryID, BusinessEntityID, SalesYTD,
       DENSE_RANK() OVER (PARTITION BY TerritoryID ORDER BY SalesYTD DESC) AS SalesRank
FROM Sales.SalesPerson WHERE TerritoryID IS NOT NULL;
