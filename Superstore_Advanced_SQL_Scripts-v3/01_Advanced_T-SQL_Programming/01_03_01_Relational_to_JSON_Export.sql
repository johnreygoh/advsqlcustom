-- Topic 1.3 | Example 1: Relational-to-JSON Export (FOR JSON PATH)
USE Superstore;
SELECT TOP 3 o.Order_ID AS [Order.ID], o.Customer_Name AS [Order.Customer],
       o.Sales AS [Metrics.Sales], p.Person AS [Region.Manager]
FROM dbo.Orders o INNER JOIN dbo.People p ON o.Region = p.Region
FOR JSON PATH, ROOT('SuperstoreOrders');
