-- Topic 12.2 | Example 2: Post-Run Reconciliation Check
USE Superstore;
SELECT COUNT(*) AS OrphanedReturns
FROM dbo.Returns r
LEFT JOIN dbo.Orders o ON r.Order_ID = o.Order_ID
WHERE o.Order_ID IS NULL;
