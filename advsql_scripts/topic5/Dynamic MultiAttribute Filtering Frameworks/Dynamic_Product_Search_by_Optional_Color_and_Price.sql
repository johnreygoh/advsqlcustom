-- Example 1: Dynamic Product Search by Optional Color and Price
CREATE OR ALTER PROCEDURE dbo.usp_SearchProducts
    @Color NVARCHAR(15) = NULL,
    @MinPrice MONEY = NULL
AS
BEGIN
    DECLARE @SQL NVARCHAR(MAX) = N'SELECT ProductID, Name, Color, ListPrice FROM Production.Product WHERE 1 = 1';
    
    IF @Color IS NOT NULL    SET @SQL += N' AND Color = @Color';
    IF @MinPrice IS NOT NULL SET @SQL += N' AND ListPrice >= @MinPrice';

    EXEC sp_executesql @SQL,
        N'@Color NVARCHAR(15), @MinPrice MONEY',
        @Color = @Color, @MinPrice = @MinPrice;
END;
GO
EXEC dbo.usp_SearchProducts @Color = N'Red', @MinPrice = 1000;
