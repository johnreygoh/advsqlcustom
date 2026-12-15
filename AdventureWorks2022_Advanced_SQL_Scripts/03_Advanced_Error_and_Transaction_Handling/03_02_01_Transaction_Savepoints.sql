-- Topic 3.2 | Example 1: Transaction Savepoints (SAVE TRANSACTION)
USE AdventureWorks2022;
BEGIN TRANSACTION;
    UPDATE Production.ProductInventory SET Quantity = Quantity - 1 WHERE ProductID = 1 AND LocationID = 1;
    SAVE TRANSACTION BeforeBonusLog;
    BEGIN TRY
        INSERT INTO Production.ScrapReason (Name) VALUES (NULL); -- Fails NOT NULL
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION BeforeBonusLog;
    END CATCH
COMMIT TRANSACTION;
