-- Topic 1.2 | Example 2: Organizational Hierarchy Traversal (Recursive CTE)
USE AdventureWorks2022;
WITH OrgCTE AS (
    SELECT BusinessEntityID, JobTitle, OrganizationNode, 0 AS Lvl
    FROM HumanResources.Employee WHERE OrganizationNode = hierarchyid::GetRoot()
    UNION ALL
    SELECT e.BusinessEntityID, e.JobTitle, e.OrganizationNode, c.Lvl + 1
    FROM HumanResources.Employee e
    INNER JOIN OrgCTE c ON e.OrganizationNode.GetAncestor(1) = c.OrganizationNode
)
SELECT BusinessEntityID, REPLICATE('  ', Lvl) + JobTitle AS IndentedTitle, Lvl FROM OrgCTE;
