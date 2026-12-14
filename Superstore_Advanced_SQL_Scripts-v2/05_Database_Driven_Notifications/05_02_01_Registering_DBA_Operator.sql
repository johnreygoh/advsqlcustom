-- Topic 5.2 | Example 1: Registering an On-Call DBA Operator
EXEC msdb.dbo.sp_add_operator @name = N'Primary_DBA', @enabled = 1, @email_address = N'primary.dba@company.com';
