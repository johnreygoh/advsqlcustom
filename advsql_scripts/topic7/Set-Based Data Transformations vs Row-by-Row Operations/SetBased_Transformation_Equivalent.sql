-- Example 2: Set-Based Transformation Equivalent (Fast)
SELECT TOP 10 
    ProductID, 
    ListPrice * 1.05 AS AdjustedPrice
FROM Production.Product
WHERE ListPrice > 0;
