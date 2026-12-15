-- Topic 9.2 | Example 1: Covering Index with INCLUDE Columns
USE Superstore;
CREATE NONCLUSTERED INDEX IX_Orders_Region_Category_Cover
ON dbo.Orders (Region, Category) INCLUDE (Sales, Profit, Quantity);
