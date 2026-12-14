-- Topic 3.3 | Example 2: Deadlock Retry Loop (Error 1205)
USE Superstore;
DECLARE @Attempt INT = 1;
WHILE @Attempt <= 3
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;
        UPDATE dbo.Orders SET Discount = 0.10 WHERE Row_ID = 1;
        COMMIT TRANSACTION;
        BREAK;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
        IF ERROR_NUMBER() = 1205 AND @Attempt < 3 BEGIN SET @Attempt += 1; WAITFOR DELAY '00:00:01'; END
        ELSE THROW;
    END CATCH
END;
