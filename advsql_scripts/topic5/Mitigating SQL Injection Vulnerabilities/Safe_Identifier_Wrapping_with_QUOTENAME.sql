-- Example 1: Safe Identifier Wrapping with QUOTENAME()
DECLARE @SortColumn SYSNAME = N'ListPrice';
DECLARE @SQL NVARCHAR(MAX) = N'
    SELECT TOP 5 Name, ListPrice 
    FROM Production.Product 
    ORDER BY ' + QUOTENAME(@SortColumn) + N' DESC;';

EXEC sp_executesql @SQL;
