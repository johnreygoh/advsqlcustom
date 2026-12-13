-- Example 2: 3-Order Moving Average per Customer
SELECT 
    CustomerID,
    OrderDate,
    TotalDue,
    AVG(TotalDue) OVER (
        PARTITION BY CustomerID 
        ORDER BY OrderDate 
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS MovingAvg3Orders
FROM Sales.SalesOrderHeader
WHERE CustomerID = 29825;
