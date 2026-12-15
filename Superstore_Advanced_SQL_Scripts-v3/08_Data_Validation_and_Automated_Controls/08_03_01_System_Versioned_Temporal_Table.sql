-- Topic 8.3 | Example 1: Creating a System-Versioned Temporal Table
USE Superstore;
CREATE TABLE dbo.RegionalManagerTemporal (
    Region NVARCHAR(50) PRIMARY KEY,
    Person NVARCHAR(100) NOT NULL,
    ValidFrom DATETIME2 GENERATED ALWAYS AS ROW START NOT NULL,
    ValidTo DATETIME2 GENERATED ALWAYS AS ROW END NOT NULL,
    PERIOD FOR SYSTEM_TIME (ValidFrom, ValidTo)
) WITH (SYSTEM_VERSIONING = ON (HISTORY_TABLE = dbo.RegionalManagerHistory));
