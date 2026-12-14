-- Topic 7.2 | Example 1: Schema Freeze Trigger (DROP_TABLE, ALTER_TABLE)
USE Superstore;
GO
CREATE OR ALTER TRIGGER trg_PreventSchemaDrop ON DATABASE FOR DROP_TABLE, ALTER_TABLE
AS
BEGIN
    PRINT 'Schema modifications are locked during the reporting freeze.';
    ROLLBACK;
END;
GO
