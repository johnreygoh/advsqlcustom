-- Topic 5.1 | Example 1: Dispatching a Plain Text Alert (sp_send_dbmail)
EXEC msdb.dbo.sp_send_dbmail
    @profile_name = 'Superstore_Alerts_Profile',
    @recipients = 'regional-managers@company.com',
    @subject = 'Superstore High-Loss Order Alert',
    @body = 'One or more discounted orders generated a profit loss exceeding -$1,000.';
