-- Topic 12.1 | Example 1: Central Operational Run Log Table
USE AdventureWorks2022;
CREATE TABLE dbo.AutomationRunLog (
    RunID INT IDENTITY PRIMARY KEY,
    PipelineName VARCHAR(100),
    RowsProcessed INT,
    Status VARCHAR(20),
    LoggedAt DATETIME2 DEFAULT SYSUTCDATETIME()
);
