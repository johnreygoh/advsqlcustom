-- Example 2: Product Bill of Materials Explosion (Production.BillOfMaterials)
WITH BOM_CTE AS (
    SELECT ProductAssemblyID, ComponentID, PerAssemblyQty, 1 AS Level
    FROM Production.BillOfMaterials
    WHERE ProductAssemblyID = 749 AND EndDate IS NULL
    UNION ALL
    SELECT b.ProductAssemblyID, b.ComponentID, b.PerAssemblyQty, c.Level + 1
    FROM Production.BillOfMaterials b
    INNER JOIN BOM_CTE c ON b.ProductAssemblyID = c.ComponentID
    WHERE b.EndDate IS NULL
)
SELECT ComponentID, PerAssemblyQty, Level
FROM BOM_CTE;
