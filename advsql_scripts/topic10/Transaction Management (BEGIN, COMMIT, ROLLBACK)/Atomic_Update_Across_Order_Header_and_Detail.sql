-- Example 1: Atomic Update Across Order Header and Detail
BEGIN TRANSACTION;
    UPDATE Sales.SalesOrderDetail
    SET OrderQty = OrderQty + 1
    WHERE SalesOrderID = 43659 AND SalesOrderDetailID = 1;

    UPDATE Sales.SalesOrderHeader
    SET ModifiedDate = GETDATE()
    WHERE SalesOrderID = 43659;
COMMIT TRANSACTION;
