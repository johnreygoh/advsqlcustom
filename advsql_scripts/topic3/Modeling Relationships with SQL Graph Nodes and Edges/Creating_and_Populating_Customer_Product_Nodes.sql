-- Example 1: Creating and Populating Customer & Product Nodes
CREATE TABLE dbo.CustomerNode (CustomerID INT, AccountNumber VARCHAR(20)) AS NODE;
CREATE TABLE dbo.ProductNode (ProductID INT, ProductName NVARCHAR(50)) AS NODE;

INSERT INTO dbo.CustomerNode (CustomerID, AccountNumber)
SELECT TOP 50 CustomerID, AccountNumber FROM Sales.Customer;

INSERT INTO dbo.ProductNode (ProductID, ProductName)
SELECT ProductID, Name FROM Production.Product;
