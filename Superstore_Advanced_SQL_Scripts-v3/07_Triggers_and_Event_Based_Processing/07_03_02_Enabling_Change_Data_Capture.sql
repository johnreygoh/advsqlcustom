-- Topic 7.3 | Example 2: Enabling Full Row-History CDC on dbo.People
USE Superstore;
EXEC sys.sp_cdc_enable_db;
EXEC sys.sp_cdc_enable_table @source_schema = N'dbo', @source_name = N'People', @role_name = NULL;
-- Query captured changes:
SELECT __$operation, Person, Region FROM cdc.dbo_People_CT;
