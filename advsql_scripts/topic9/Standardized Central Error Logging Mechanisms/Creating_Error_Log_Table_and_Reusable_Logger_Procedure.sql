-- Example 1: Creating an Error Log Table and Reusable Logger Procedure
CREATE TABLE dbo.AppErrorLog (
    ErrorLogID INT IDENTITY PRIMARY KEY,
    LogTime DATETIME2 DEFAULT SYSDATETIME(),
    UserName SYSNAME DEFAULT SUSER_SNAME(),
    ProcName SYSNAME NULL,
    ErrorNumber INT,
    ErrorMessage NVARCHAR(4000)
);
GO

CREATE OR ALTER PROCEDURE dbo.usp_LogError AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO dbo.AppErrorLog (ProcName, ErrorNumber, ErrorMessage)
    VALUES (ERROR_PROCEDURE(), ERROR_NUMBER(), ERROR_MESSAGE());
END;
GO