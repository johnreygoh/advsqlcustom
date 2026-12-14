-- Topic 5.3 | Example 1: Threshold Metric Check Query
USE Superstore;
SELECT o.Order_ID, o.Customer_Name, o.Region, o.Sales, r.Returned
FROM dbo.Orders o INNER JOIN dbo.Returns r ON o.Order_ID = r.Order_ID
WHERE o.Sales > 10000 AND r.Returned = 'Yes';
