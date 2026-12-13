-- Example 2: Dynamic Sales Order Search by Customer and Date Range
CREATE OR ALTER PROCEDURE dbo.usp_SearchOrders
    @CustomerID INT = NULL,
    @StartDate DATETIME = NULL
AS
BEGIN
    DECLARE @SQL NVARCHAR(MAX) = N'SELECT SalesOrderID, CustomerID, OrderDate, TotalDue FROM Sales.SalesOrderHeader WHERE 1 = 1';

    IF @CustomerID IS NOT NULL SET @SQL += N' AND CustomerID = @CustomerID';
    IF @StartDate IS NOT NULL  SET @SQL += N' AND OrderDate >= @StartDate';

    EXEC sp_executesql @SQL,
        N'@CustomerID INT, @StartDate DATETIME',
        @CustomerID = @CustomerID, @StartDate = @StartDate;
END;
GO
EXEC dbo.usp_SearchOrders @CustomerID = 29825;
