-- Topic 8.2 | Example 1: Foreign Key with Cascading Integrity Rules
USE Superstore;
-- Requires Region in dbo.People to have a UNIQUE or PRIMARY KEY constraint first
CREATE TABLE dbo.RegionalTargets (
    TargetID INT PRIMARY KEY,
    Region NVARCHAR(50) NOT NULL REFERENCES dbo.People(Region) ON DELETE CASCADE,
    TargetSales DECIMAL(12,2) NOT NULL
);
