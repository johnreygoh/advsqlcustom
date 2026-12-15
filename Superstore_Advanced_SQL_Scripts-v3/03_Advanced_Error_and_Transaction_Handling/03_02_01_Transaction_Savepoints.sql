-- Topic 3.2 | Example 1: Transaction Savepoints (SAVE TRANSACTION)
USE Superstore;
BEGIN TRANSACTION;
    UPDATE dbo.Orders SET Ship_Mode = 'First Class' WHERE Row_ID = 1;
    SAVE TRANSACTION BeforeReturnInsert;
    BEGIN TRY
        INSERT INTO dbo.Returns (Returned, Order_ID) VALUES (NULL, NULL);
        SELECT 1 / 0; -- Simulated secondary step failure
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION BeforeReturnInsert;
    END CATCH
COMMIT TRANSACTION;
