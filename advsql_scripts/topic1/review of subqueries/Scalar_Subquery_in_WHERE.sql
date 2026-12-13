-- Example 1: Scalar Subquery in WHERE (Above-Average Product Prices)
SELECT Name, ListPrice
FROM Production.Product
WHERE ListPrice > (SELECT AVG(ListPrice) FROM Production.Product WHERE ListPrice > 0);
