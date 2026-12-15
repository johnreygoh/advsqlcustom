-- Topic 1.3 | Example 2: Parameterized Dynamic Search (sp_executesql)
USE Superstore;
DECLARE @Region NVARCHAR(50) = N'West', @MinSales DECIMAL(10,2) = 500.00;
DECLARE @SQL NVARCHAR(MAX) = N'SELECT Order_ID, Product_Name, Region, Sales FROM dbo.Orders WHERE Sales >= @pSales'
                           + CASE WHEN @Region IS NOT NULL THEN N' AND Region = @pRegion' ELSE N'' END;
EXEC sp_executesql @SQL, N'@pRegion NVARCHAR(50), @pSales DECIMAL(10,2)', @pRegion = @Region, @pSales = @MinSales;
