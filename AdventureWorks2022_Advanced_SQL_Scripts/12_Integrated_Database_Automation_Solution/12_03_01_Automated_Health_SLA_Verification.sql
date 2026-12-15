-- Topic 12.3 | Example 1: Automated Health & SLA Verification Query
USE AdventureWorks2022;
SELECT (SELECT COUNT(*) FROM dbo.AutomationRunLog WHERE Status = 'FAILED' AND LoggedAt > DATEADD(DAY, -1, SYSUTCDATETIME())) AS FailedRuns24h,
       (SELECT actual_state_desc FROM sys.database_query_store_options) AS QueryStoreState;
