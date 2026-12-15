-- Topic 2.2 | Example 2: Set-Based UPDATE via TVP
USE AdventureWorks2022;
GO
CREATE OR ALTER PROCEDURE Production.usp_BulkUpdatePrices
    @PriceList Production.ProductPriceUpdateType READONLY
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE p SET p.ListPrice = tvp.NewListPrice, p.ModifiedDate = GETDATE()
    FROM Production.Product p INNER JOIN @PriceList tvp ON p.ProductID = tvp.ProductID;
END;
GO
