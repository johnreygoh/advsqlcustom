-- Topic 2.1 | Example 2: Execution Context Switching (WITH EXECUTE AS)
USE AdventureWorks2022;
GO
CREATE OR ALTER PROCEDURE HumanResources.usp_ViewDepartmentCount
WITH EXECUTE AS OWNER
AS
BEGIN
    SET NOCOUNT ON;
    SELECT GroupName, COUNT(*) AS DeptCount FROM HumanResources.Department GROUP BY GroupName;
END;
GO
