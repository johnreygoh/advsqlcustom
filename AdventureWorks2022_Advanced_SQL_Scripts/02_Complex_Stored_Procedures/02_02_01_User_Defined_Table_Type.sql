-- Topic 2.2 | Example 1: User-Defined Table Type Creation
USE AdventureWorks2022;
GO
CREATE TYPE Production.ProductPriceUpdateType AS TABLE (
    ProductID INT PRIMARY KEY,
    NewListPrice MONEY NOT NULL
);
GO
