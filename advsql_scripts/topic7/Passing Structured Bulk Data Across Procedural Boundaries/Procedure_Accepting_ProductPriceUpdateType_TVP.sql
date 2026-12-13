-- Example 1: Procedure Accepting a ProductPriceUpdateType TVP
CREATE OR ALTER PROCEDURE dbo.usp_PreviewPriceUpdates
    @PriceList dbo.ProductPriceUpdateType READONLY
AS
BEGIN
    SET NOCOUNT ON;
    SELECT p.ProductID, p.Name, p.ListPrice AS CurrentPrice, pl.NewListPrice
    FROM Production.Product p
    JOIN @PriceList pl ON p.ProductID = pl.ProductID;
END;
GO
DECLARE @Batch dbo.ProductPriceUpdateType;
INSERT INTO @Batch VALUES (776, 3500.00), (777, 3600.00);
EXEC dbo.usp_PreviewPriceUpdates @PriceList = @Batch;
