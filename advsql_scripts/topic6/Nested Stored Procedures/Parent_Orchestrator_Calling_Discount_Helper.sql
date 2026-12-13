-- Example 2: Parent Orchestrator Calling Discount Helper
CREATE OR ALTER PROCEDURE dbo.usp_GetDiscountedOrderSummary @SalesOrderID INT AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @SubTotal MONEY, @Discounted MONEY;

    SELECT @SubTotal = SubTotal FROM Sales.SalesOrderHeader WHERE SalesOrderID = @SalesOrderID;
    EXEC dbo.usp_CalculateOrderDiscount @OrderTotal = @SubTotal, @DiscountRate = 0.10, @FinalTotal = @Discounted OUTPUT;

    SELECT @SalesOrderID AS OrderID, @SubTotal AS Original, @Discounted AS AfterDiscount;
END;
GO
EXEC dbo.usp_GetDiscountedOrderSummary @SalesOrderID = 43659;
