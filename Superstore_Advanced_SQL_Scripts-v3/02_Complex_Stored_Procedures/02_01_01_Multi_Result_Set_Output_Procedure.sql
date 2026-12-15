-- Topic 2.1 | Example 1: Multi-Result Set & OUTPUT Parameter Procedure
USE Superstore;
GO
CREATE OR ALTER PROCEDURE dbo.usp_GetCustomerSummary
    @CustomerID NVARCHAR(20), @OrderCount INT OUTPUT
	
AS
BEGIN
    SET NOCOUNT ON;
    SELECT @OrderCount = COUNT(DISTINCT Order_ID) FROM dbo.Orders WHERE Customer_ID = @CustomerID;
    SELECT TOP 5 Order_ID, Order_Date, Sales, Profit FROM dbo.Orders WHERE Customer_ID = @CustomerID ORDER BY Order_Date DESC;
END;
GO
DECLARE @Cnt INT; 
EXEC dbo.usp_GetCustomerSummary @CustomerID = N'CG-12520', @OrderCount = @Cnt OUTPUT; 
SELECT @Cnt AS TotalOrders;
