USE Superstore;
GO

CREATE OR ALTER PROCEDURE dbo.usp_ViewRegionalManagerSummary
WITH EXECUTE AS OWNER
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @SQL NVARCHAR(MAX) = N'
        SELECT p.Person AS RegionalManager, o.Region, COUNT(*) AS LineItems, SUM(o.Sales) AS TotalSales
        FROM dbo.Orders o
        INNER JOIN dbo.People p ON o.Region = p.Region
        GROUP BY p.Person, o.Region;';
    EXEC sp_executesql @SQL;
END;
GO