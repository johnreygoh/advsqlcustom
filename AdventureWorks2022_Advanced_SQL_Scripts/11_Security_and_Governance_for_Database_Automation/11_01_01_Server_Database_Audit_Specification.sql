-- Topic 11.1 | Example 1: Creating a Server Audit & Database Audit Specification
USE master;
CREATE SERVER AUDIT AW_HR_ServerAudit TO FILE (FILEPATH = 'C:\Temp\Audits\');
ALTER SERVER AUDIT AW_HR_ServerAudit WITH (STATE = ON);
USE AdventureWorks2022;
CREATE DATABASE AUDIT SPECIFICATION AW_PayHistory_Audit FOR SERVER AUDIT AW_HR_ServerAudit
ADD (SELECT, UPDATE ON HumanResources.EmployeePayHistory BY public) WITH (STATE = ON);
