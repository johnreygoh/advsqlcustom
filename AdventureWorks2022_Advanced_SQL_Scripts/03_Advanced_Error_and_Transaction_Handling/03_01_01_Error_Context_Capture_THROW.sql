-- Topic 3.1 | Example 1: Error Context Capture & THROW
USE AdventureWorks2022;
BEGIN TRY
    DELETE FROM Production.Product WHERE ProductID = 1; -- Fails due to FK constraint
END TRY
BEGIN CATCH
    SELECT ERROR_NUMBER() AS ErrNum, ERROR_SEVERITY() AS Severity, ERROR_MESSAGE() AS ErrMsg;
    THROW;
END CATCH;
