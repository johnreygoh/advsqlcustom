-- Example 2: Explicit Cycle Prevention via Visited Path Tracking
WITH SafeBOM AS (
    SELECT 
        ProductAssemblyID, 
        ComponentID, 
        CAST(CONCAT('/', ProductAssemblyID, '/', ComponentID, '/') AS VARCHAR(MAX)) AS Path
    FROM Production.BillOfMaterials
    WHERE ProductAssemblyID = 749 AND EndDate IS NULL
    UNION ALL
    SELECT 
        b.ProductAssemblyID, 
        b.ComponentID, 
        CAST(CONCAT(s.Path, b.ComponentID, '/') AS VARCHAR(MAX))
    FROM Production.BillOfMaterials b
    INNER JOIN SafeBOM s ON b.ProductAssemblyID = s.ComponentID
    WHERE b.EndDate IS NULL
      AND s.Path NOT LIKE CONCAT('%/', b.ComponentID, '/%') -- Blocks cycles
)
SELECT ProductAssemblyID, ComponentID, Path
FROM SafeBOM;
