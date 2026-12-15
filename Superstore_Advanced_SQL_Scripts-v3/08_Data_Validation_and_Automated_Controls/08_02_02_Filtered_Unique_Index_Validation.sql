-- Topic 8.2 | Example 2: Filtered Unique Index for Cross-Row Uniqueness
USE Superstore;
CREATE UNIQUE NONCLUSTERED INDEX UX_UniqueReturnedOrder
ON dbo.Returns (Order_ID) WHERE Returned = 'Yes';
