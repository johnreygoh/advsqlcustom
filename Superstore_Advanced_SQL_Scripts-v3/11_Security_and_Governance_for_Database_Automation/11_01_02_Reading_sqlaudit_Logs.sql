-- Topic 11.1 | Example 2: Reading .sqlaudit Compliance Logs via T-SQL
SELECT event_time, server_principal_name, statement
FROM sys.fn_get_audit_file('C:\Temp\Audits\*.sqlaudit', DEFAULT, DEFAULT);
