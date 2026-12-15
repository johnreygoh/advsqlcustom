-- Topic 2.2 | Example 1: User-Defined Table Type Creation
USE Superstore;
GO
CREATE TYPE dbo.ProductDiscountUpdateType AS TABLE (
    Product_ID NVARCHAR(30) PRIMARY KEY,
    NewDiscount DECIMAL(4,2) NOT NULL
);
GO
