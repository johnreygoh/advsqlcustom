-- Topic 8.3 | Example 2: Point-in-Time Query (FOR SYSTEM_TIME AS OF)
USE AdventureWorks2022;
SELECT VendorID, TierLevel, ValidFrom, ValidTo
FROM dbo.VendorTier FOR SYSTEM_TIME AS OF '2026-06-01T00:00:00';
