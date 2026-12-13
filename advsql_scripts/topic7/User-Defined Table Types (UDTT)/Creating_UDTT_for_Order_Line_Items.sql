-- Example 2: Creating a UDTT for Order Line Items
CREATE TYPE dbo.OrderLineItemType AS TABLE (
    ProductID INT NOT NULL,
    OrderQty SMALLINT NOT NULL,
    UnitPrice MONEY NOT NULL
);
