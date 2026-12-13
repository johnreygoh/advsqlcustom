-- Example 1: Limiting Depth with OPTION (MAXRECURSION)
WITH DeepHierarchy AS (
    SELECT ProductAssemblyID, ComponentID, 1 AS Depth
    FROM Production.BillOfMaterials
    WHERE ProductAssemblyID = 749 AND EndDate IS NULL
    UNION ALL
    SELECT b.ProductAssemblyID, b.ComponentID, d.Depth + 1
    FROM Production.BillOfMaterials b
    INNER JOIN DeepHierarchy d ON b.ProductAssemblyID = d.ComponentID
    WHERE b.EndDate IS NULL
)
SELECT * FROM DeepHierarchy
OPTION (MAXRECURSION 5); -- Throws error if depth exceeds 5
