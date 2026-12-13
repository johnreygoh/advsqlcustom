-- Example 1: Organizational Reporting Hierarchy (HumanResources.Employee)
WITH OrgChart AS (
    SELECT 
        BusinessEntityID, 
        JobTitle, 
        ISNULL(OrganizationNode, hierarchyid::GetRoot()) AS OrganizationNode, 
        0 AS OrgLevel
    FROM HumanResources.Employee
    WHERE OrganizationLevel IS NULL -- CEO (Root in AdventureWorks2022)
    UNION ALL
    SELECT 
        e.BusinessEntityID, 
        e.JobTitle, 
        e.OrganizationNode, 
        oc.OrgLevel + 1
    FROM HumanResources.Employee e
    INNER JOIN OrgChart oc 
        ON e.OrganizationNode.GetAncestor(1) = oc.OrganizationNode
)
SELECT BusinessEntityID, JobTitle, OrgLevel
FROM OrgChart
WHERE OrgLevel <= 2
ORDER BY OrgLevel, BusinessEntityID;