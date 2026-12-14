-- Topic 12.1 | Example 2: Master Wrapper Procedure with Error & Alert Integration
USE Superstore;
GO
CREATE OR ALTER PROCEDURE dbo.usp_RunControlledPipeline
AS
BEGIN
    BEGIN TRY
        UPDATE STATISTICS dbo.Orders;
        INSERT INTO dbo.AutomationRunLog (PipelineName, RowsProcessed, Status) VALUES ('OrdersStatsRefresh', @@ROWCOUNT, 'SUCCESS');
    END TRY
    BEGIN CATCH
        INSERT INTO dbo.AutomationRunLog (PipelineName, RowsProcessed, Status) VALUES ('OrdersStatsRefresh', 0, 'FAILED');
        EXEC msdb.dbo.sp_send_dbmail @profile_name = 'Superstore_Alerts_Profile', @recipients = 'dba@company.com',
             @subject = 'Pipeline Failure: OrdersStatsRefresh', @body = ERROR_MESSAGE();
        THROW;
    END CATCH
END;
GO
