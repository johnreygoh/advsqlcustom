-- Example 1: ROLLUP (Hierarchical Totals: Territory → Year → Grand Total)
SELECT 
    TerritoryID,
    YEAR(OrderDate) AS OrderYear,
    SUM(TotalDue) AS TotalSales
FROM Sales.SalesOrderHeader
GROUP BY ROLLUP (TerritoryID, YEAR(OrderDate));
