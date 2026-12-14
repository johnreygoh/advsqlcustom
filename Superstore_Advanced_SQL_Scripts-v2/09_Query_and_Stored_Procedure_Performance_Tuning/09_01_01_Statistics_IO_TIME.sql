-- Topic 9.1 | Example 1: Capturing Actual I/O & Execution Statistics
USE Superstore;
SET STATISTICS IO, TIME ON;
SELECT o.Order_ID, o.Region, p.Person AS Manager, o.Sales, r.Returned
FROM dbo.Orders o
INNER JOIN dbo.People p ON o.Region = p.Region
LEFT JOIN dbo.Returns r ON o.Order_ID = r.Order_ID
WHERE o.Region = N'West';
SET STATISTICS IO, TIME OFF;
