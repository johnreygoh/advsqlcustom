-- Example 2: LAG and LEAD (Comparing Consecutive Customer Orders)
SELECT 
    CustomerID,
    SalesOrderID,
    OrderDate,
    TotalDue,
    LAG(TotalDue) OVER (PARTITION BY CustomerID ORDER BY OrderDate) AS PreviousOrderTotal,
    LEAD(OrderDate) OVER (PARTITION BY CustomerID ORDER BY OrderDate) AS NextOrderDate
FROM Sales.SalesOrderHeader
WHERE CustomerID = 11091;
