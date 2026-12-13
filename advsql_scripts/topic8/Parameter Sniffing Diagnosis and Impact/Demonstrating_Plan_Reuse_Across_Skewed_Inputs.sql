-- Example 2: Demonstrating Plan Reuse Across Skewed Inputs
EXEC dbo.usp_GetOrdersByCustomer @CustomerID = 29825; -- Compiles & caches plan
EXEC dbo.usp_GetOrdersByCustomer @CustomerID = 11091; -- Reuses first compiled plan
