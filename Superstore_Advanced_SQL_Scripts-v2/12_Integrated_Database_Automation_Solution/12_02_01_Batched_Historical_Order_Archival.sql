-- Topic 12.2 | Example 1: Batched Historical Order Archival
USE Superstore;
SELECT TOP 0 * INTO dbo.Orders_Archive FROM dbo.Orders;
INSERT INTO dbo.Orders_Archive
SELECT TOP (1000) * FROM dbo.Orders WHERE Order_Date < '2015-01-01';
