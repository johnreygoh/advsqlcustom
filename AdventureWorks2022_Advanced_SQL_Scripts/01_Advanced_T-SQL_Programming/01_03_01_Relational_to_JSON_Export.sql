-- Topic 1.3 | Example 1: Relational-to-JSON Export (FOR JSON PATH)
USE AdventureWorks2022;
SELECT TOP 3 ProductID AS [Product.ID], Name AS [Product.Name], ListPrice AS [Pricing.ListPrice]
FROM Production.Product WHERE ListPrice > 0
FOR JSON PATH, ROOT('Catalog');
