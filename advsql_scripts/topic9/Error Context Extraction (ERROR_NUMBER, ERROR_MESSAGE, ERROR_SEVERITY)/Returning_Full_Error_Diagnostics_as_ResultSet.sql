-- Example 1: Returning Full Error Diagnostics as a Result Set
BEGIN TRY
    SELECT 1 / 0 AS DivideByZeroTest;
END TRY
BEGIN CATCH
    SELECT 
        ERROR_NUMBER() AS ErrorNumber,
        ERROR_SEVERITY() AS Severity,
        ERROR_STATE() AS ErrorState,
        ERROR_LINE() AS ErrorLine,
        ERROR_MESSAGE() AS ErrorMessage;
END CATCH;
