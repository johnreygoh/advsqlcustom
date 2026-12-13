-- Example 2: Aggregating Incoming Order Lines via TVP
CREATE OR ALTER PROCEDURE dbo.usp_CalculateCartTotal
    @Lines dbo.OrderLineItemType READONLY
AS
BEGIN
    SET NOCOUNT ON;
    SELECT SUM(l.OrderQty * l.UnitPrice) AS CartTotal, COUNT(*) AS ItemCount
    FROM @Lines l
    JOIN Production.Product p ON l.ProductID = p.ProductID;
END;
GO
DECLARE @Cart dbo.OrderLineItemType;
INSERT INTO @Cart VALUES (776, 2, 3399.99), (777, 1, 3399.99);
EXEC dbo.usp_CalculateCartTotal @Lines = @Cart;
