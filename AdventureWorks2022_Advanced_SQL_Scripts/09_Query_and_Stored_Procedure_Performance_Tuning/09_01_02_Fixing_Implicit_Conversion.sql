-- Topic 9.1 | Example 2: Fixing Implicit Conversion Warnings
USE AdventureWorks2022;
-- NationalIDNumber is NVARCHAR(15); passing N'295847284' enables an Index Seek instead of Convert_Implicit Scan
SELECT BusinessEntityID, JobTitle FROM HumanResources.Employee WHERE NationalIDNumber = N'295847284';
