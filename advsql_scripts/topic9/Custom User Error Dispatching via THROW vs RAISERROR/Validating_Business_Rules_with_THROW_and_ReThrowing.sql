-- Example 1: Validating Business Rules with THROW and Re-Throwing
CREATE OR ALTER PROCEDURE dbo.usp_ValidateDiscount
    @DiscountPct DECIMAL(5,2)
AS
BEGIN
    BEGIN TRY
        IF @DiscountPct > 0.50
            THROW 50001, 'Discount cannot exceed 50% without director approval.', 1;
        SELECT @DiscountPct AS ApprovedDiscount;
    END TRY
    BEGIN CATCH
        THROW; -- Re-throws exact error and line number to caller
    END CATCH;
END;
GO
EXEC dbo.usp_ValidateDiscount @DiscountPct = 0.65;
