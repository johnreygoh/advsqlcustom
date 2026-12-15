-- Topic 8.1 | Example 2: Dynamic DEFAULT Constraint with Session Metadata
USE AdventureWorks2022;
CREATE TABLE dbo.OrderApprovalControl (
    ApprovalID INT IDENTITY PRIMARY KEY,
    SalesOrderID INT NOT NULL,
    ApprovedBy SYSNAME NOT NULL CONSTRAINT DF_Approval_User DEFAULT (ORIGINAL_LOGIN()),
    ApprovedUTC DATETIME2 NOT NULL CONSTRAINT DF_Approval_Time DEFAULT (SYSUTCDATETIME())
);
