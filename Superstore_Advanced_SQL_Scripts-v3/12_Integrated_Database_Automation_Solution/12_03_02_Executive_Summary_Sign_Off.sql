-- Topic 12.3 | Example 2: Generating an Executive Summary Sign-Off Snapshot
USE Superstore;
SELECT DB_NAME() AS DatabaseName,
       (SELECT COUNT(*) FROM dbo.Orders) AS TotalOrderLines,
       (SELECT COUNT(*) FROM dbo.People) AS TotalManagers,
       (SELECT COUNT(*) FROM dbo.Returns) AS TotalReturns,
       SYSUTCDATETIME() AS VerifiedAtUTC;
