-- Topic 7.1 | Example 1: Set-Based Price Audit AFTER UPDATE Trigger
USE AdventureWorks2022;
CREATE TABLE dbo.ProductPriceAudit (ProductID INT, OldPrice MONEY, NewPrice MONEY, ChangedAt DATETIME2 DEFAULT SYSUTCDATETIME());
GO
CREATE OR ALTER TRIGGER Production.trg_AuditProductPrice ON Production.Product AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    IF UPDATE(ListPrice)
        INSERT INTO dbo.ProductPriceAudit (ProductID, OldPrice, NewPrice)
        SELECT i.ProductID, d.ListPrice, i.ListPrice
        FROM inserted i INNER JOIN deleted d ON i.ProductID = d.ProductID WHERE i.ListPrice <> d.ListPrice;
END;
GO
