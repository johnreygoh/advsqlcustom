-- Example 1: UNPIVOT Product Cost vs. List Price into Attribute-Value Rows
SELECT ProductID, Name, PriceType, Amount
FROM (
    SELECT ProductID, Name, StandardCost, ListPrice
    FROM Production.Product
    WHERE ListPrice > 0
) AS p
UNPIVOT (
    Amount FOR PriceType IN (StandardCost, ListPrice)
) AS unpvt;
