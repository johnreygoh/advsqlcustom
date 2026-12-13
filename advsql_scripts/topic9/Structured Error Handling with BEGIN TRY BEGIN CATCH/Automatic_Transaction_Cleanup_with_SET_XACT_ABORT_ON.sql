-- Example 2: Automatic Transaction Cleanup with SET XACT_ABORT ON
SET XACT_ABORT ON;
BEGIN TRY
    BEGIN TRANSACTION;
        UPDATE Production.Product SET SafetyStockLevel = 500 WHERE ProductID = 776;
        UPDATE Production.Product SET ReorderPoint = -10 WHERE ProductID = 776; -- Fails
    COMMIT TRANSACTION;
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
    PRINT 'Transaction rolled back cleanly.';
END CATCH;
