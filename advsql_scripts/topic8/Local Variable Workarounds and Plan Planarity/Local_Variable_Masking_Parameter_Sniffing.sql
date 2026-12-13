-- Example 1: Local Variable Masking Parameter Sniffing
CREATE OR ALTER PROCEDURE dbo.usp_GetOrdersLocalVar
    @TerritoryID INT
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @LocalTerritoryID INT = @TerritoryID; -- Optimizer cannot sniff value

    SELECT SalesOrderID, OrderDate, TotalDue
    FROM Sales.SalesOrderHeader
    WHERE TerritoryID = @LocalTerritoryID;
END;
