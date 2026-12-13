-- Example 2: Multi-Hop Recommendation Pattern (Co-Purchased Products)
SELECT DISTINCT p2.ProductName AS RecommendedProduct
FROM dbo.ProductNode p1, dbo.Purchased pur1, dbo.CustomerNode c, dbo.Purchased pur2, dbo.ProductNode p2
WHERE MATCH(p1<-(pur1)-c-(pur2)->p2)
  AND p1.ProductID = 776
  AND p2.ProductID <> 776;
