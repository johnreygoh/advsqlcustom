-- Example 1: PARTITION BY and ORDER BY (Highest-Priced Product per Subcategory)
SELECT 
    ProductSubcategoryID,
    Name,
    ListPrice,
    FIRST_VALUE(Name) OVER (
        PARTITION BY ProductSubcategoryID 
        ORDER BY ListPrice DESC
    ) AS MostExpensiveInSubcategory
FROM Production.Product
WHERE ProductSubcategoryID IS NOT NULL;
