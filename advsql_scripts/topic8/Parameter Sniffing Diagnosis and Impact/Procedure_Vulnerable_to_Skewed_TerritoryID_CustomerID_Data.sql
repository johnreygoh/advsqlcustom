-- Example 1: Procedure Vulnerable to Skewed TerritoryID / CustomerID Data
CREATE OR ALTER PROCEDURE dbo.usp_GetOrdersByCustomer
    @CustomerID INT
AS
BEGIN
    SET NOCOUNT ON;
    -- CustomerID 11091 has ~28 orders; other customers may have 1 order
    SELECT SalesOrderID, OrderDate, TotalDue, Comment
    FROM Sales.SalesOrderHeader
    WHERE CustomerID = @CustomerID;
END;
