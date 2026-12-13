-- Example 1: Adding a Computed Column for a JSON Property
CREATE TABLE dbo.SalesOrderAuditJson (
    AuditID INT IDENTITY PRIMARY KEY,
    Payload NVARCHAR(MAX) CHECK (ISJSON(Payload) = 1),
    TerritoryName AS CAST(JSON_VALUE(Payload, '$.Territory') AS NVARCHAR(50))
);

INSERT INTO dbo.SalesOrderAuditJson (Payload)
SELECT TOP 100 
    (SELECT soh.SalesOrderID, st.Name AS Territory FOR JSON PATH, WITHOUT_ARRAY_WRAPPER)
FROM Sales.SalesOrderHeader soh
JOIN Sales.SalesTerritory st ON soh.TerritoryID = st.TerritoryID;
