-- Example 1: Catching a Constraint Violation on Production.Product
BEGIN TRY
    UPDATE Production.Product
    SET ListPrice = -50.00 -- Violates CK_Product_ListPrice
    WHERE ProductID = 776;
END TRY
BEGIN CATCH
    PRINT 'Update failed: Invalid list price supplied.';
END CATCH;
