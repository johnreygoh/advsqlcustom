-- Topic 7.3 | Example 2: Enabling Full Row-History CDC on HumanResources.Department
USE AdventureWorks2022;
EXEC sys.sp_cdc_enable_db;
EXEC sys.sp_cdc_enable_table @source_schema = N'HumanResources', @source_name = N'Department', @role_name = NULL;
-- Query captured changes:
SELECT __$operation, DepartmentID, Name, GroupName FROM cdc.HumanResources_Department_CT;
