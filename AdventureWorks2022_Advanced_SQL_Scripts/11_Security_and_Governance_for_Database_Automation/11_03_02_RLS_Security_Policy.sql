-- Topic 11.3 | Example 2: Binding the Security Policy to Sales.SalesOrderHeader
USE AdventureWorks2022;
CREATE SECURITY POLICY Security.SalesTerritoryPolicy
ADD FILTER PREDICATE Security.fn_TerritoryPredicate(TerritoryID) ON Sales.SalesOrderHeader
WITH (STATE = ON);
