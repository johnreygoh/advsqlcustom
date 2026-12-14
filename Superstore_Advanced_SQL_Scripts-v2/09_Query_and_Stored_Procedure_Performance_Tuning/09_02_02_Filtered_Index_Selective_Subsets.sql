-- Topic 9.2 | Example 2: Filtered Index for Selective Subsets
USE Superstore;
CREATE NONCLUSTERED INDEX IX_Orders_NegativeProfit
ON dbo.Orders (Order_ID, [Sub-Category], Discount, Profit) WHERE Profit < 0;
