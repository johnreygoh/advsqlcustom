-- Example 1: Dirty Read Demonstration (READ UNCOMMITTED)
-- Session 1 (Run without committing):
BEGIN TRANSACTION;
UPDATE Production.Product SET ListPrice = 9999.99 WHERE ProductID = 776;

-- Session 2 (Reads uncommitted "dirty" value):
SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
SELECT ProductID, ListPrice FROM Production.Product WHERE ProductID = 776;

-- Session 1:
ROLLBACK TRANSACTION;
