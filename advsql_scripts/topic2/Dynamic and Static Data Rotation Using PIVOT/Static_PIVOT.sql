-- Example 1: Static PIVOT (Order Count per Territory by Year)
SELECT TerritoryID, [2011], [2012], [2013], [2014]
FROM (
    SELECT TerritoryID, YEAR(OrderDate) AS OrderYear, SalesOrderID
    FROM Sales.SalesOrderHeader
) AS SourceData
PIVOT (
    COUNT(SalesOrderID) FOR OrderYear IN ([2011], [2012], [2013], [2014])
) AS PivotTable
ORDER BY TerritoryID;
