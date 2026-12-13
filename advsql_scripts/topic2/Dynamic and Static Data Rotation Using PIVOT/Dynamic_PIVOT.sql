-- Example 2: Dynamic PIVOT (Auto-Generating Year Columns)
DECLARE @Cols NVARCHAR(MAX), @SQL NVARCHAR(MAX);

SELECT @Cols = STRING_AGG(QUOTENAME(OrderYear), ',')
FROM (SELECT DISTINCT YEAR(OrderDate) AS OrderYear FROM Sales.SalesOrderHeader) AS Years;

SET @SQL = '
SELECT TerritoryID, ' + @Cols + '
FROM (
    SELECT TerritoryID, YEAR(OrderDate) AS OrderYear, SalesOrderID
    FROM Sales.SalesOrderHeader
) src
PIVOT (COUNT(SalesOrderID) FOR OrderYear IN (' + @Cols + ')) pvt
ORDER BY TerritoryID;';

EXEC sp_executesql @SQL;
