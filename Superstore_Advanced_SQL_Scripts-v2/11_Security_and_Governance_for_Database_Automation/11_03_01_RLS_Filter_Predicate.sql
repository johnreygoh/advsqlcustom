-- Topic 11.3 | Example 1: Inline Table-Valued Filter Predicate
USE Superstore;
GO
CREATE SCHEMA Security;
GO
CREATE FUNCTION Security.fn_RegionPredicate(@Region NVARCHAR(50))
RETURNS TABLE WITH SCHEMABINDING
AS RETURN SELECT 1 AS fn_result
   WHERE @Region = CAST(SESSION_CONTEXT(N'UserRegion') AS NVARCHAR(50)) OR IS_MEMBER('db_owner') = 1;
GO
