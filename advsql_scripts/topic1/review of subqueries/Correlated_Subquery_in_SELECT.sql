-- Example 2: Correlated Subquery in SELECT (Order Count per Customer)
SELECT TOP 1000
    c.CustomerID,
    (SELECT COUNT(*) 
     FROM Sales.SalesOrderHeader soh 
     WHERE soh.CustomerID = c.CustomerID) AS TotalOrders
FROM Sales.Customer c;
