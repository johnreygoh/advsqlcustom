-- Example 2: Cross-Tabulating Revenue by Product Color
SELECT 
    ProductSubcategoryID,
    SUM(CASE WHEN Color = 'Black' THEN ListPrice ELSE 0 END) AS BlackTotalPrice,
    SUM(CASE WHEN Color = 'Red' THEN ListPrice ELSE 0 END) AS RedTotalPrice,
    SUM(CASE WHEN Color = 'Silver' THEN ListPrice ELSE 0 END) AS SilverTotalPrice
FROM Production.Product
WHERE ProductSubcategoryID IS NOT NULL
GROUP BY ProductSubcategoryID;
