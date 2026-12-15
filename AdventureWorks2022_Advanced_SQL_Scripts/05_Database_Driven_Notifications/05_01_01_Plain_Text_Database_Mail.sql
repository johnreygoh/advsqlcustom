-- Topic 5.1 | Example 1: Dispatching a Plain Text Alert (sp_send_dbmail)
EXEC msdb.dbo.sp_send_dbmail
    @profile_name = 'AW_Alerts_Profile',
    @recipients = 'dba-team@company.com',
    @subject = 'AdventureWorks2022 Low Stock Warning',
    @body = 'One or more products have dropped below safety stock levels.';
