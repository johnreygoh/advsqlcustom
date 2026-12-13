-- Example 1: Running Total of Sales per Salesperson
SELECT 
    SalesPersonID,
    OrderDate,
    TotalDue,
    SUM(TotalDue) OVER (
        PARTITION BY SalesPersonID 
        ORDER BY OrderDate, SalesOrderID
    ) AS CumulativeSales
FROM Sales.SalesOrderHeader
WHERE SalesPersonID IS NOT NULL;
