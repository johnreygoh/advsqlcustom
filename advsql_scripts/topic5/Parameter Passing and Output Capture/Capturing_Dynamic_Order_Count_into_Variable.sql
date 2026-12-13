-- Example 1: Capturing Dynamic Order Count into a Variable
DECLARE @SQL NVARCHAR(MAX) = N'
    SELECT @OrderCount = COUNT(*) 
    FROM Sales.SalesOrderHeader 
    WHERE TerritoryID = @TerritoryID;';
DECLARE @Total INT;

EXEC sp_executesql 
    @stmt = @SQL,
    @params = N'@TerritoryID INT, @OrderCount INT OUTPUT',
    @TerritoryID = 4,
    @OrderCount = @Total OUTPUT;

SELECT @Total AS Territory4Orders;
