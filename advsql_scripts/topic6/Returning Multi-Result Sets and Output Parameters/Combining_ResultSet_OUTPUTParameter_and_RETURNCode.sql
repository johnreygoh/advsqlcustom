-- Example 2: Combining Result Set, OUTPUT Parameter, and RETURN Code
CREATE OR ALTER PROCEDURE dbo.usp_GetCustomerOrdersWithCount
    @CustomerID INT,
    @OrderCount INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT SalesOrderID, OrderDate, TotalDue
    FROM Sales.SalesOrderHeader WHERE CustomerID = @CustomerID;

    SET @OrderCount = @@ROWCOUNT;
    RETURN CASE WHEN @OrderCount > 0 THEN 0 ELSE 1 END;
END;
GO
DECLARE @Cnt INT, @Status INT;
EXEC @Status = dbo.usp_GetCustomerOrdersWithCount @CustomerID = 29825, @OrderCount = @Cnt OUTPUT;
SELECT @Cnt AS OrdersReturned, @Status AS StatusCode;
