-- Topic 2.1 | Example 1: Multi-Result Set & OUTPUT Parameter Procedure
USE AdventureWorks2022;
GO
CREATE OR ALTER PROCEDURE Sales.usp_GetCustomerSummary
    @CustomerID INT, @OrderCount INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT @OrderCount = COUNT(*) FROM Sales.SalesOrderHeader WHERE CustomerID = @CustomerID;
    SELECT TOP 5 SalesOrderID, OrderDate, TotalDue FROM Sales.SalesOrderHeader WHERE CustomerID = @CustomerID ORDER BY OrderDate DESC;
END;
GO
DECLARE @Cnt INT; EXEC Sales.usp_GetCustomerSummary @CustomerID = 29825, @OrderCount = @Cnt OUTPUT; SELECT @Cnt AS TotalOrders;
