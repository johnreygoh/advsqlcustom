-- Example 1: Master Header + Line Items in One Execution
CREATE OR ALTER PROCEDURE dbo.usp_GetOrderDetailsBundle @SalesOrderID INT AS
BEGIN
    SET NOCOUNT ON;
    SELECT SalesOrderID, OrderDate, CustomerID, TotalDue
    FROM Sales.SalesOrderHeader WHERE SalesOrderID = @SalesOrderID;

    SELECT SalesOrderDetailID, ProductID, OrderQty, UnitPrice, LineTotal
    FROM Sales.SalesOrderDetail WHERE SalesOrderID = @SalesOrderID;
END;
GO
EXEC dbo.usp_GetOrderDetailsBundle @SalesOrderID = 43659;
