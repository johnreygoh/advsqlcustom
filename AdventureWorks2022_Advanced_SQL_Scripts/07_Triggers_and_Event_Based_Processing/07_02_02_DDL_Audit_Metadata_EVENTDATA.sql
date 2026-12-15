-- Topic 7.2 | Example 2: Capturing DDL Audit Metadata via EVENTDATA()
USE AdventureWorks2022;
CREATE TABLE dbo.DDLAuditLog (EventTime DATETIME2, EventType SYSNAME, LoginName SYSNAME, CommandText NVARCHAR(MAX));
GO
CREATE OR ALTER TRIGGER trg_LogDDLChanges ON DATABASE FOR CREATE_PROCEDURE, ALTER_PROCEDURE
AS
BEGIN
    DECLARE @Data XML = EVENTDATA();
    INSERT INTO dbo.DDLAuditLog VALUES (SYSUTCDATETIME(),
        @Data.value('(/EVENT_INSTANCE/EventType)[1]', 'SYSNAME'),
        @Data.value('(/EVENT_INSTANCE/LoginName)[1]', 'SYSNAME'),
        @Data.value('(/EVENT_INSTANCE/TSQLCommand/CommandText)[1]', 'NVARCHAR(MAX)'));
END;
GO
