-- Example 2: Creating and Populating a Purchased Edge Table
CREATE TABLE dbo.Purchased (OrderQty INT) AS EDGE;

INSERT INTO dbo.Purchased ($from_id, $to_id, OrderQty)
SELECT DISTINCT cn.$node_id, pn.$node_id, sod.OrderQty
FROM Sales.SalesOrderHeader soh
JOIN Sales.SalesOrderDetail sod ON soh.SalesOrderID = sod.SalesOrderID
JOIN dbo.CustomerNode cn ON soh.CustomerID = cn.CustomerID
JOIN dbo.ProductNode pn ON sod.ProductID = pn.ProductID;
