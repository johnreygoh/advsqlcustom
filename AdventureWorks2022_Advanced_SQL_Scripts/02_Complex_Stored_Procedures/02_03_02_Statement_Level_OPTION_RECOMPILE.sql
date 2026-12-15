-- Topic 2.3 | Example 2: Statement-Level OPTION (RECOMPILE) for Skewed Parameters
USE AdventureWorks2022;
GO
CREATE OR ALTER PROCEDURE Sales.usp_GetOrdersByTerritory @TerritoryID INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT SalesOrderID, CustomerID, TotalDue
    FROM Sales.SalesOrderHeader WHERE TerritoryID = @TerritoryID
    OPTION (RECOMPILE);
END;
GO
