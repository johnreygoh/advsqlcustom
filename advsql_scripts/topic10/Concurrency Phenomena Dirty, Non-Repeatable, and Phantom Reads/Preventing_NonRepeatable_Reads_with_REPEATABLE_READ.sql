-- Example 2: Preventing Non-Repeatable Reads with REPEATABLE READ
SET TRANSACTION ISOLATION LEVEL REPEATABLE READ;
BEGIN TRANSACTION;
    SELECT ListPrice FROM Production.Product WHERE ProductID = 776; -- Holds shared lock
    -- Any concurrent UPDATE to ProductID 776 waits until COMMIT
    SELECT ListPrice FROM Production.Product WHERE ProductID = 776; -- Guaranteed identical
COMMIT TRANSACTION;
