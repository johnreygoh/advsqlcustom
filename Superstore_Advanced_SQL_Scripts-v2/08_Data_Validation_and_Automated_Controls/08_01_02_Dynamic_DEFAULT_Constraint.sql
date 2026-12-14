-- Topic 8.1 | Example 2: Dynamic DEFAULT Constraint with Session Metadata
USE Superstore;
CREATE TABLE dbo.DiscountApprovalControl (
    ApprovalID INT IDENTITY PRIMARY KEY,
    Order_ID NVARCHAR(30) NOT NULL,
    ApprovedBy SYSNAME NOT NULL CONSTRAINT DF_DiscountApproval_User DEFAULT (ORIGINAL_LOGIN()),
    ApprovedUTC DATETIME2 NOT NULL CONSTRAINT DF_DiscountApproval_Time DEFAULT (SYSUTCDATETIME())
);
