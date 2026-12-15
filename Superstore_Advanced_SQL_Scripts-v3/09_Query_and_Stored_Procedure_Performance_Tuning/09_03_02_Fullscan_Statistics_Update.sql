-- Topic 9.3 | Example 2: Full-Scan Statistics Update for Skewed Columns
USE Superstore;
UPDATE STATISTICS dbo.Orders IX_Orders_Region_Category_Cover WITH FULLSCAN;
