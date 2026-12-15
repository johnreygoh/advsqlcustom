-- Topic 8.3 | Example 2: Point-in-Time Query (FOR SYSTEM_TIME AS OF)
USE Superstore;
SELECT Region, Person, ValidFrom, ValidTo
FROM dbo.RegionalManagerTemporal FOR SYSTEM_TIME AS OF '2026-06-01T00:00:00';
