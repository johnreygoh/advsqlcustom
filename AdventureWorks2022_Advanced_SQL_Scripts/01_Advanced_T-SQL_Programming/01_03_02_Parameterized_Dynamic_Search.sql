-- Topic 1.3 | Example 2: Parameterized Dynamic Search (sp_executesql)
USE AdventureWorks2022;
DECLARE @Color NVARCHAR(15) = N'Black', @MinPrice MONEY = 500.00;
DECLARE @SQL NVARCHAR(MAX) = N'SELECT ProductID, Name, Color, ListPrice FROM Production.Product WHERE ListPrice >= @pPrice'
                           + CASE WHEN @Color IS NOT NULL THEN N' AND Color = @pColor' ELSE N'' END;
EXEC sp_executesql @SQL, N'@pColor NVARCHAR(15), @pPrice MONEY', @pColor = @Color, @pPrice = @MinPrice;
