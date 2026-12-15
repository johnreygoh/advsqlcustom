-- Topic 3.1 | Example 2: Custom Business Rule Validation (THROW 50001)
DECLARE @AdjustQty INT = -5000;
IF @AdjustQty < -1000
    THROW 50001, 'Inventory adjustment exceeds maximum single-transaction threshold.', 1;
