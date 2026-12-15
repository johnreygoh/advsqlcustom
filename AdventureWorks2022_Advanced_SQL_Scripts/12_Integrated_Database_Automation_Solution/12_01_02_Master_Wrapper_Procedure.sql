-- Topic 12.1 | Example 2: Master Wrapper Procedure with Error & Alert Integration
USE AdventureWorks2022;
GO
CREATE OR ALTER PROCEDURE dbo.usp_RunControlledPipeline
AS
BEGIN
    BEGIN TRY
        UPDATE STATISTICS Sales.SalesOrderHeader;
        INSERT INTO dbo.AutomationRunLog (PipelineName, RowsProcessed, Status) VALUES ('StatsRefresh', @@ROWCOUNT, 'SUCCESS');
    END TRY
    BEGIN CATCH
        INSERT INTO dbo.AutomationRunLog (PipelineName, RowsProcessed, Status) VALUES ('StatsRefresh', 0, 'FAILED');
        EXEC msdb.dbo.sp_send_dbmail @profile_name = 'AW_Alerts_Profile', @recipients = 'dba@company.com',
             @subject = 'Pipeline Failure: StatsRefresh', @body = ERROR_MESSAGE();
        THROW;
    END CATCH
END;
GO
