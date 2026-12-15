-- Topic 5.3 | Example 2: Cooldown Deduplication Gate
USE AdventureWorks2022;
CREATE TABLE dbo.AlertHistory (AlertKey VARCHAR(100) PRIMARY KEY, LastSent DATETIME2 NOT NULL);
-- Gate check before sending:
IF NOT EXISTS (SELECT 1 FROM dbo.AlertHistory WHERE AlertKey = 'HighValueOrder_43659' AND LastSent > DATEADD(MINUTE, -60, SYSUTCDATETIME()))
BEGIN
    MERGE dbo.AlertHistory AS t USING (SELECT 'HighValueOrder_43659' AS k) AS s ON t.AlertKey = s.k
    WHEN MATCHED THEN UPDATE SET LastSent = SYSUTCDATETIME()
    WHEN NOT MATCHED THEN INSERT (AlertKey, LastSent) VALUES (s.k, SYSUTCDATETIME());
END;
