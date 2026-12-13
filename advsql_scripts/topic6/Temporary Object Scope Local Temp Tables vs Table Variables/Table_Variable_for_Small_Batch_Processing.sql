-- Example 2: Table Variable for Small Batch Processing
DECLARE @TargetProducts TABLE (
    ProductID INT PRIMARY KEY,
    DiscountPct DECIMAL(4,2)
);

INSERT INTO @TargetProducts VALUES (776, 0.10), (777, 0.15);

SELECT p.Name, p.ListPrice, p.ListPrice * (1 - tp.DiscountPct) AS PromoPrice
FROM Production.Product p
JOIN @TargetProducts tp ON p.ProductID = tp.ProductID;
