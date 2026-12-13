-- Example 2: ROWS vs. RANGE (Handling Tie Values on Same Order Date)
SELECT 
    OrderDate,
    SalesOrderID,
    TotalDue,
    SUM(TotalDue) OVER (ORDER BY OrderDate ROWS UNBOUNDED PRECEDING) AS RunningByRow,
    SUM(TotalDue) OVER (ORDER BY OrderDate RANGE UNBOUNDED PRECEDING) AS RunningByDateTie
FROM Sales.SalesOrderHeader
WHERE CustomerID = 29825;
