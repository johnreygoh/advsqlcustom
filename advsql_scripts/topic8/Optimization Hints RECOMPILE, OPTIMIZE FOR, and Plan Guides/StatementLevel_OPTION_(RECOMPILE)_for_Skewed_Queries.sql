-- Example 1: Statement-Level OPTION (RECOMPILE) for Skewed Queries
CREATE OR ALTER PROCEDURE dbo.usp_GetOrdersRecompile
    @CustomerID INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT SalesOrderID, OrderDate, TotalDue
    FROM Sales.SalesOrderHeader
    WHERE CustomerID = @CustomerID
    OPTION (RECOMPILE);
END;
