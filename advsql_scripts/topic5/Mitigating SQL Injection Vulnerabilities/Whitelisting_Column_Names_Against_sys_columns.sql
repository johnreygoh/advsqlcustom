-- Example 2: Whitelisting Column Names Against sys.columns
DECLARE @UserCol SYSNAME = N'Color';
DECLARE @SQL NVARCHAR(MAX);

IF EXISTS (
    SELECT 1 FROM sys.columns 
    WHERE object_id = OBJECT_ID('Production.Product') AND name = @UserCol
)
BEGIN
    SET @SQL = N'SELECT DISTINCT ' + QUOTENAME(@UserCol) + N' FROM Production.Product;';
    EXEC sp_executesql @SQL;
END
