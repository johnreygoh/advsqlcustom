-- Example 1: Counting Orders by Status Flags (SUM(CASE WHEN ...))
SELECT 
    TerritoryID,
    COUNT(*) AS TotalOrders,
    SUM(CASE WHEN OnlineOrderFlag = 1 THEN 1 ELSE 0 END) AS OnlineOrders,
    SUM(CASE WHEN OnlineOrderFlag = 0 THEN 1 ELSE 0 END) AS ResellerOrders
FROM Sales.SalesOrderHeader
GROUP BY TerritoryID
ORDER BY TerritoryID;
