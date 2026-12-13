-- Example 2: Indexing the Computed Column for Fast Seek Queries
CREATE INDEX IX_SalesOrderAuditJson_Territory 
ON dbo.SalesOrderAuditJson (TerritoryName);

SELECT AuditID, TerritoryName, Payload
FROM dbo.SalesOrderAuditJson
WHERE TerritoryName = 'Northwest';
