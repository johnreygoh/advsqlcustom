-- Topic 1.1 | Example 1: Regional Sales Ranking (DENSE_RANK)
USE Superstore;
SELECT Region, Customer_ID, SUM(Sales) AS TotalSales,
       DENSE_RANK() OVER (PARTITION BY Region ORDER BY SUM(Sales) DESC) AS RegionalRank
FROM dbo.Orders GROUP BY Region, Customer_ID;
