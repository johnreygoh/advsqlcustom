-- Topic 1.2 | Example 1: Multi-Level Subtotals (ROLLUP)
USE Superstore;
SELECT Region, Category, SUM(Sales) AS Revenue
FROM dbo.Orders
GROUP BY ROLLUP (Region, Category);
