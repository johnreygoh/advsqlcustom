-- Topic 1.2 | Example 2: Regional-to-Category Rollup Tree (Recursive CTE)
USE Superstore;
WITH RegionTree AS (
    SELECT CAST(Person AS NVARCHAR(200)) AS NodeName, Region, 0 AS Lvl
    FROM dbo.People
    UNION ALL
    SELECT DISTINCT CAST(o.Category AS NVARCHAR(200)), o.Region, 1
    FROM dbo.Orders o INNER JOIN RegionTree rt ON o.Region = rt.Region WHERE rt.Lvl = 0
)
SELECT REPLICATE('  ', Lvl) + NodeName AS HierarchyNode, Region, Lvl FROM RegionTree ORDER BY Region, Lvl;
