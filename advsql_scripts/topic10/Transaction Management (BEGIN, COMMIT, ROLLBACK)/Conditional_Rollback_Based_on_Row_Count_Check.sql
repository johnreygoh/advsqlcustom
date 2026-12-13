-- Example 2: Conditional Rollback Based on Row Count Check
BEGIN TRANSACTION;
    UPDATE Production.Product
    SET ListPrice = ListPrice * 1.10
    WHERE ProductSubcategoryID = 9999; -- Non-existent subcategory

    IF @@ROWCOUNT = 0
    BEGIN
        ROLLBACK TRANSACTION;
        PRINT 'No products updated; transaction rolled back.';
    END
    ELSE
        COMMIT TRANSACTION;
