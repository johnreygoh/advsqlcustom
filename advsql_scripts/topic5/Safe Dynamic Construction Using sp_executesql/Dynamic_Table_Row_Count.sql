-- Example 1: Dynamic Table Row Count
DECLARE @TableName SYSNAME = N'Production.Product';
DECLARE @SQL NVARCHAR(MAX) = N'SELECT COUNT(*) AS [RowCount] FROM ' + @TableName;

EXEC sp_executesql @SQL;
