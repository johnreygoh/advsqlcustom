-- Example 2: Parameterized Dynamic Filter on Production.Product
DECLARE @SQL NVARCHAR(MAX) = N'
    SELECT ProductID, Name, ListPrice 
    FROM Production.Product 
    WHERE Color = @Color AND ListPrice >= @MinPrice;';

EXEC sp_executesql 
    @stmt = @SQL,
    @params = N'@Color NVARCHAR(15), @MinPrice MONEY',
    @Color = N'Black',
    @MinPrice = 500.00;
