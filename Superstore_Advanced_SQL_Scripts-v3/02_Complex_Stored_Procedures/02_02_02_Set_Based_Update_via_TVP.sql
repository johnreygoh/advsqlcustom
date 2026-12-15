-- Topic 2.2 | Example 2: Set-Based UPDATE via TVP
USE Superstore;
GO
CREATE OR ALTER PROCEDURE dbo.usp_BulkUpdateDiscounts
    @DiscountList dbo.ProductDiscountUpdateType READONLY
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE o SET o.Discount = tvp.NewDiscount
    FROM dbo.Orders o INNER JOIN @DiscountList tvp ON o.Product_ID = tvp.Product_ID;
END;
GO
