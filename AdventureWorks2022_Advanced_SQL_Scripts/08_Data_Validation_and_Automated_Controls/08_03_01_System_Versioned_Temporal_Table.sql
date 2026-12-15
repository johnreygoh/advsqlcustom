-- Topic 8.3 | Example 1: Creating a System-Versioned Temporal Table
USE AdventureWorks2022;
CREATE TABLE dbo.VendorTier (
    VendorID INT PRIMARY KEY,
    TierLevel VARCHAR(20) NOT NULL,
    ValidFrom DATETIME2 GENERATED ALWAYS AS ROW START NOT NULL,
    ValidTo DATETIME2 GENERATED ALWAYS AS ROW END NOT NULL,
    PERIOD FOR SYSTEM_TIME (ValidFrom, ValidTo)
) WITH (SYSTEM_VERSIONING = ON (HISTORY_TABLE = dbo.VendorTierHistory));
