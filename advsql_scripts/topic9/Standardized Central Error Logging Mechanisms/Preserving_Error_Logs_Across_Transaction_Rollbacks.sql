-- Example 2: Preserving Error Logs Across Transaction Rollbacks
BEGIN TRY
    BEGIN TRANSACTION;
        UPDATE Production.Product SET ListPrice = -1 WHERE ProductID = 776;
    COMMIT TRANSACTION;
END TRY
BEGIN CATCH
    DECLARE @ErrNum INT = ERROR_NUMBER(), @ErrMsg NVARCHAR(4000) = ERROR_MESSAGE();
    IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;

    INSERT INTO dbo.AppErrorLog (ProcName, ErrorNumber, ErrorMessage)
    VALUES (OBJECT_NAME(@@PROCID), @ErrNum, @ErrMsg);
END CATCH;

SELECT * FROM dbo.AppErrorLog;
