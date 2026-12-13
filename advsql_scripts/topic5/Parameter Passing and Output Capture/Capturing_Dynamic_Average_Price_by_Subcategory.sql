-- Example 2: Capturing Dynamic Average Price by Subcategory
DECLARE @SQL NVARCHAR(MAX) = N'
    SELECT @AvgPrice = AVG(ListPrice) 
    FROM Production.Product 
    WHERE ProductSubcategoryID = @SubcatID;';
DECLARE @Result MONEY;

EXEC sp_executesql 
    @stmt = @SQL,
    @params = N'@SubcatID INT, @AvgPrice MONEY OUTPUT',
    @SubcatID = 1,
    @AvgPrice = @Result OUTPUT;

SELECT @Result AS AverageListPrice;
