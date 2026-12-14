-- Topic 7.1 | Example 2: INSTEAD OF DELETE Return-Logging Trigger on a View
USE Superstore;
GO
CREATE OR ALTER VIEW dbo.vw_ActiveOrders AS
SELECT o.Row_ID, o.Order_ID, o.Customer_Name, o.Sales
FROM dbo.Orders o LEFT JOIN dbo.Returns r ON o.Order_ID = r.Order_ID WHERE r.Order_ID IS NULL;
GO
CREATE OR ALTER TRIGGER dbo.trg_SoftReturnOrder ON dbo.vw_ActiveOrders INSTEAD OF DELETE
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO dbo.Returns (Returned, Order_ID)
    SELECT DISTINCT 'Yes', d.Order_ID FROM deleted d;
END;
GO
