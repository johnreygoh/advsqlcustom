-- Example 2: Running a Transaction Under SNAPSHOT Isolation
SET TRANSACTION ISOLATION LEVEL SNAPSHOT;
BEGIN TRANSACTION;
    -- Reads consistent version of data as of transaction start time
    SELECT SUM(TotalDue) AS ConsistentSalesTotal
    FROM Sales.SalesOrderHeader
    WHERE TerritoryID = 1;
COMMIT TRANSACTION;
