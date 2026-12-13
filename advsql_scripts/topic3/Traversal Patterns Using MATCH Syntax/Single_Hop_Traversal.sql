-- Example 1: Single-Hop Traversal (Products Bought by Specific Customers)
SELECT c.AccountNumber, p.ProductName, pur.OrderQty
FROM dbo.CustomerNode c, dbo.Purchased pur, dbo.ProductNode p
WHERE MATCH(c-(pur)->p)
  AND c.CustomerID = 11000;
