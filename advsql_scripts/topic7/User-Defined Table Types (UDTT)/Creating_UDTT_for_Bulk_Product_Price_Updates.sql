-- Example 1: Creating a UDTT for Bulk Product Price Updates
CREATE TYPE dbo.ProductPriceUpdateType AS TABLE (
    ProductID INT NOT NULL PRIMARY KEY,
    NewListPrice MONEY NOT NULL CHECK (NewListPrice >= 0)
);
