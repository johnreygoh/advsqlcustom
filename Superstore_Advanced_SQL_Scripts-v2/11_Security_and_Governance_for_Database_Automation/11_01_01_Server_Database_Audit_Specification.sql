-- Topic 11.1 | Example 1: Creating a Server Audit & Database Audit Specification
USE master;
CREATE SERVER AUDIT Superstore_Audit TO FILE (FILEPATH = 'C:\Temp\Audits\');
ALTER SERVER AUDIT Superstore_Audit WITH (STATE = ON);
USE Superstore;
CREATE DATABASE AUDIT SPECIFICATION Superstore_Orders_Audit FOR SERVER AUDIT Superstore_Audit
ADD (SELECT, UPDATE ON dbo.Orders BY public) WITH (STATE = ON);
