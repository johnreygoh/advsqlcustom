-- Topic 3.1 | Example 2: Custom Business Rule Validation (THROW 50001)
DECLARE @Discount DECIMAL(4,2) = 0.85;
IF @Discount > 0.80
    THROW 50001, 'Discount exceeds maximum authorized Superstore threshold of 80%.', 1;
