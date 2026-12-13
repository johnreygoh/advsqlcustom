-- Example 1: Local Temp Table with Index for Larger Intermediate Data
CREATE TABLE #HighValueOrders (
    SalesOrderID INT PRIMARY KEY,
    CustomerID INT,
    TotalDue MONEY
);

INSERT INTO #HighValueOrders
SELECT SalesOrderID, CustomerID, TotalDue
FROM Sales.SalesOrderHeader WHERE TotalDue > 50000;

CREATE INDEX IX_Customer ON #HighValueOrders (CustomerID);
SELECT CustomerID, COUNT(*) AS BigOrders FROM #HighValueOrders GROUP BY CustomerID;
DROP TABLE #HighValueOrders;
