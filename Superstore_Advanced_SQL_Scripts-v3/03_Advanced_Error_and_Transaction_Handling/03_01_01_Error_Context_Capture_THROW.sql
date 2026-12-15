-- Topic 3.1 | Example 1: Error Context Capture & THROW
USE Superstore;
BEGIN TRY
    INSERT INTO dbo.Orders (Row_ID, Order_ID, Sales) VALUES ('INVALID_INT', 'CA-2026-999999', 100.00);
END TRY
BEGIN CATCH
    SELECT ERROR_NUMBER() AS ErrNum, ERROR_SEVERITY() AS Severity, ERROR_MESSAGE() AS ErrMsg;
    THROW;
END CATCH;
