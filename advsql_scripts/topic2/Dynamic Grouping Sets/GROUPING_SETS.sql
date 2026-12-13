-- Example 2: GROUPING SETS (Custom Subtotals Without Full CUBE Combinations)
SELECT 
    TerritoryID,
    SalesPersonID,
    SUM(TotalDue) AS TotalSales
FROM Sales.SalesOrderHeader
WHERE SalesPersonID IS NOT NULL
GROUP BY GROUPING SETS (
    (TerritoryID),
    (SalesPersonID),
    ()
);
