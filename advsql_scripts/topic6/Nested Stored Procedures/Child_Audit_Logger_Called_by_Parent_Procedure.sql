-- Example 1: Child Audit Logger Called by Parent Procedure
CREATE OR ALTER PROCEDURE dbo.usp_LogPriceCheck @ProductID INT AS
BEGIN
    PRINT CONCAT('Audit: Checked ProductID ', @ProductID, ' at NestLevel ', @@NESTLEVEL);
END;
GO
CREATE OR ALTER PROCEDURE dbo.usp_InspectProduct @ProductID INT AS
BEGIN
    SET NOCOUNT ON;
    EXEC dbo.usp_LogPriceCheck @ProductID = @ProductID;
    SELECT ProductID, Name, ListPrice FROM Production.Product WHERE ProductID = @ProductID;
END;
GO
EXEC dbo.usp_InspectProduct @ProductID = 776;
