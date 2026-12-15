-- Topic 6.3 | Example 1: Staging Validation Gate Before Merge
USE Superstore;
SELECT * FROM dbo.StagingReturns WHERE Returned NOT IN ('Yes', 'No') OR Order_ID IS NULL; -- Quarantine check
INSERT INTO dbo.Returns (Returned, Order_ID)
SELECT Returned, Order_ID FROM dbo.StagingReturns WHERE Returned = 'Yes' AND Order_ID IS NOT NULL;
