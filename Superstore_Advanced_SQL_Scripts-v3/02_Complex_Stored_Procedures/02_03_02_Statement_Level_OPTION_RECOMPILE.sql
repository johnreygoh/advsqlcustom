-- Topic 2.3 | Example 2: Statement-Level OPTION (RECOMPILE) for Skewed Parameters
USE Superstore;
GO
CREATE OR ALTER PROCEDURE dbo.usp_GetOrdersByState @State NVARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;
    SELECT Order_ID, Customer_Name, Sales, Profit
    FROM dbo.Orders WHERE State = @State
    OPTION (RECOMPILE);
END;
GO
