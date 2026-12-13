-- Example 1: Storing and Reading Filter State in sp_set_session_context
EXEC sp_set_session_context @key = N'ActiveTerritoryID', @value = 4;

SELECT SalesOrderID, TerritoryID, TotalDue
FROM Sales.SalesOrderHeader
WHERE TerritoryID = CAST(SESSION_CONTEXT(N'ActiveTerritoryID') AS INT);
