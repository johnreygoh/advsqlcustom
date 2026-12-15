-- Topic 5.2 | Example 2: Creating a Severity 17+ Alert
EXEC msdb.dbo.sp_add_alert @name = N'Severity_17_Alert', @message_id = 0, @severity = 17, @enabled = 1;
EXEC msdb.dbo.sp_add_notification @alert_name = N'Severity_17_Alert', @operator_name = N'Primary_DBA', @notification_method = 1;
