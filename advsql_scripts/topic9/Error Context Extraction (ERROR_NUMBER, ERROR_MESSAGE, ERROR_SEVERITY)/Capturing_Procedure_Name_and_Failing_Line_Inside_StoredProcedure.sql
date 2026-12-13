-- Example 2: Capturing Procedure Name and Failing Line Inside a Stored Procedure
CREATE OR ALTER PROCEDURE dbo.usp_TestErrorDiagnostics AS
BEGIN
    BEGIN TRY
        DELETE FROM Production.Product WHERE ProductID = 776; -- Fails due to FK constraints
    END TRY
    BEGIN CATCH
        SELECT 
            ISNULL(ERROR_PROCEDURE(), 'Ad-Hoc') AS FailingProc,
            ERROR_LINE() AS FailingLine,
            ERROR_NUMBER() AS ErrCode,
            ERROR_MESSAGE() AS ErrDetails;
    END CATCH;
END;
GO
EXEC dbo.usp_TestErrorDiagnostics;
