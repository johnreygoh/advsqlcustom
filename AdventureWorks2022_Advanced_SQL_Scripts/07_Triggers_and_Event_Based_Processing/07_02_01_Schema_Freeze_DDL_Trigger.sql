-- Topic 7.2 | Example 1: Schema Freeze Trigger (DROP_TABLE, ALTER_TABLE)
USE AdventureWorks2022;
GO
CREATE OR ALTER TRIGGER trg_PreventSchemaDrop ON DATABASE FOR DROP_TABLE, ALTER_TABLE
AS
BEGIN
    PRINT 'Schema modifications are locked during the release freeze.';
    ROLLBACK;
END;
GO
