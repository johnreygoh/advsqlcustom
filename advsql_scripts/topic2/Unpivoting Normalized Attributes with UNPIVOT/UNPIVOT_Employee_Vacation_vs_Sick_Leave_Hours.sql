-- Example 2: UNPIVOT Employee Vacation vs. Sick Leave Hours
SELECT BusinessEntityID, JobTitle, LeaveType, HoursAvailable
FROM (
    SELECT BusinessEntityID, JobTitle, VacationHours, SickLeaveHours
    FROM HumanResources.Employee
) AS emp
UNPIVOT (
    HoursAvailable FOR LeaveType IN (VacationHours, SickLeaveHours)
) AS unpvt;
