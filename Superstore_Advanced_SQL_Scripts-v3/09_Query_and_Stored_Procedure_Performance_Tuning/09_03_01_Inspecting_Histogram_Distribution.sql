-- Topic 9.3 | Example 1: Inspecting Histogram Distribution (DBCC SHOW_STATISTICS)
USE Superstore;
DBCC SHOW_STATISTICS ('dbo.Orders', 'IX_Orders_Region_Category_Cover') WITH HISTOGRAM;
