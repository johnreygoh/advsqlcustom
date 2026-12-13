-- Example 2: Rolling Back to a Savepoint Without Aborting Outer Work
BEGIN TRANSACTION;
    UPDATE Production.Product SET Color = 'Blue' WHERE ProductID = 776;
    SAVE TRANSACTION BeforeSecondUpdate;

    UPDATE Production.Product SET Color = 'Green' WHERE ProductID = 777;
    ROLLBACK TRANSACTION BeforeSecondUpdate; -- Reverts Product 777 only

COMMIT TRANSACTION; -- Product 776 remains 'Blue'
