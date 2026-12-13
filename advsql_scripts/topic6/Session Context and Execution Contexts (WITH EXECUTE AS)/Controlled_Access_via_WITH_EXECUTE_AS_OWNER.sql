-- Example 2: Controlled Access via WITH EXECUTE AS OWNER
CREATE OR ALTER PROCEDURE dbo.usp_GetEmployeeDirectory
WITH EXECUTE AS OWNER
AS
BEGIN
    SET NOCOUNT ON;
    SELECT BusinessEntityID, JobTitle, HireDate
    FROM HumanResources.Employee;
END;
GO
EXEC dbo.usp_GetEmployeeDirectory;
