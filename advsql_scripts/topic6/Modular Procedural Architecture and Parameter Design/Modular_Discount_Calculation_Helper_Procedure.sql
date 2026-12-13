-- Example 2: Modular Discount Calculation Helper Procedure
CREATE OR ALTER PROCEDURE dbo.usp_CalculateOrderDiscount
    @OrderTotal MONEY,
    @DiscountRate DECIMAL(4,2) = 0.05,
    @FinalTotal MONEY OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET @FinalTotal = @OrderTotal * (1 - @DiscountRate);
END;
GO
DECLARE @Net MONEY;
EXEC dbo.usp_CalculateOrderDiscount @OrderTotal = 2000, @FinalTotal = @Net OUTPUT;
SELECT @Net AS NetAmount;
