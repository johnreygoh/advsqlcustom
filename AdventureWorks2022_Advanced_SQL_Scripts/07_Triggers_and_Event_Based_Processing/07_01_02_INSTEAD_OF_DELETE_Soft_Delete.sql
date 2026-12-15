-- Topic 7.1 | Example 2: INSTEAD OF DELETE Soft-Delete Trigger on a View
USE AdventureWorks2022;
GO
CREATE OR ALTER VIEW Production.vw_ActiveProducts AS
SELECT ProductID, Name, SellEndDate FROM Production.Product WHERE SellEndDate IS NULL;
GO
CREATE OR ALTER TRIGGER Production.trg_SoftDeleteProduct ON Production.vw_ActiveProducts INSTEAD OF DELETE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE p SET p.SellEndDate = GETDATE()
    FROM Production.Product p INNER JOIN deleted d ON p.ProductID = d.ProductID;
END;
GO
