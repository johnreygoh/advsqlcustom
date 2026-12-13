-- Example 2: FOR JSON PATH (Custom Nested Object Structure with ROOT)
SELECT TOP 3
    SalesOrderID AS [Order.ID],
    OrderDate AS [Order.Date],
    TotalDue AS [Order.Total]
FROM Sales.SalesOrderHeader
FOR JSON PATH, ROOT('SalesOrders');
