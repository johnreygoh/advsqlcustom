-- Topic 11.3 | Example 1: Inline Table-Valued Filter Predicate
USE AdventureWorks2022;
GO
CREATE SCHEMA Security;
GO
CREATE FUNCTION Security.fn_TerritoryPredicate(@TerritoryID INT)
RETURNS TABLE WITH SCHEMABINDING
AS RETURN SELECT 1 AS fn_result WHERE @TerritoryID = CAST(SESSION_CONTEXT(N'TerritoryID') AS INT) OR IS_MEMBER('db_owner') = 1;
GO
