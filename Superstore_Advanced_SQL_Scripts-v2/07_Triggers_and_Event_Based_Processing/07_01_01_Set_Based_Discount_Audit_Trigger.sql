-- Topic 7.1 | Example 1: Set-Based Discount Audit AFTER UPDATE Trigger
USE Superstore;
CREATE TABLE dbo.OrderDiscountAudit (Row_ID INT, OldDiscount DECIMAL(4,2), NewDiscount DECIMAL(4,2), ChangedAt DATETIME2 DEFAULT SYSUTCDATETIME());
GO
CREATE OR ALTER TRIGGER dbo.trg_AuditOrderDiscount ON dbo.Orders AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    IF UPDATE(Discount)
        INSERT INTO dbo.OrderDiscountAudit (Row_ID, OldDiscount, NewDiscount)
        SELECT i.Row_ID, d.Discount, i.Discount
        FROM inserted i INNER JOIN deleted d ON i.Row_ID = d.Row_ID WHERE i.Discount <> d.Discount;
END;
GO
