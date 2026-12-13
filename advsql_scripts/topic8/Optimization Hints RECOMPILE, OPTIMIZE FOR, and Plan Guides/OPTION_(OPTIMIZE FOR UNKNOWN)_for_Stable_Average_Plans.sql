-- Example 2: OPTION (OPTIMIZE FOR UNKNOWN) for Stable Average Plans
CREATE OR ALTER PROCEDURE dbo.usp_GetOrdersOptimizeUnknown
    @TerritoryID INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT SalesOrderID, OrderDate, TotalDue
    FROM Sales.SalesOrderHeader
    WHERE TerritoryID = @TerritoryID
    OPTION (OPTIMIZE FOR (@TerritoryID UNKNOWN));
END;
