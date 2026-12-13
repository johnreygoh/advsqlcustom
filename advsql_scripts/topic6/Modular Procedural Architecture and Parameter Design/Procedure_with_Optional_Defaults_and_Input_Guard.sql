-- Example 1: Procedure with Optional Defaults and Input Guard
CREATE OR ALTER PROCEDURE dbo.usp_GetTopProductsByCategory
    @SubcategoryID INT,
    @TopN INT = 5
AS
BEGIN
    SET NOCOUNT ON;
    IF @TopN <= 0 RETURN;

    SELECT TOP (@TopN) ProductID, Name, ListPrice
    FROM Production.Product
    WHERE ProductSubcategoryID = @SubcategoryID
    ORDER BY ListPrice DESC;
END;
GO
EXEC dbo.usp_GetTopProductsByCategory @SubcategoryID = 1;
