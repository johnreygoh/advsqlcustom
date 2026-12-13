-- Example 2: Comparing Sniffed Parameter vs. Local Variable Cardinality
-- Run with Actual Execution Plan (Ctrl+M) enabled in SSMS to compare Estimated Rows:
EXEC dbo.usp_GetOrdersOptimizeUnknown @TerritoryID = 1;
EXEC dbo.usp_GetOrdersLocalVar @TerritoryID = 1;
