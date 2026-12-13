-- Example 1: DENSE_RANK and NTILE (Ranking Products & Price Quartiles)
SELECT 
    Name,
    ListPrice,
    DENSE_RANK() OVER (ORDER BY ListPrice DESC) AS PriceRank,
    NTILE(4) OVER (ORDER BY ListPrice DESC) AS PriceQuartile
FROM Production.Product
WHERE ListPrice > 0;
