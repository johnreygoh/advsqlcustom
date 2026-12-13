-- Example 1: FOR JSON AUTO (Quick Serialization of Top Products)
SELECT TOP 3 ProductID, Name, ListPrice
FROM Production.Product
WHERE ListPrice > 0
FOR JSON AUTO;
