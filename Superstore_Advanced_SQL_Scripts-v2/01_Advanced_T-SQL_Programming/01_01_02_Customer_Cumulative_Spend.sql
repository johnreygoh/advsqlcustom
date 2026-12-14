-- Topic 1.1 | Example 2: Customer Cumulative Spend (ROWS UNBOUNDED PRECEDING)
USE Superstore;
SELECT Customer_ID, Order_ID, Order_Date, Sales,
       SUM(Sales) OVER (PARTITION BY Customer_ID ORDER BY Order_Date, Order_ID
                       ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS RunningTotal
FROM dbo.Orders WHERE Customer_ID = 'CG-12520';
