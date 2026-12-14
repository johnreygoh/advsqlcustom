-- Topic 11.2 | Example 2: Masking Customer Names (DYNAMIC DATA MASKING)
USE Superstore;
ALTER TABLE dbo.Orders
ALTER COLUMN Customer_Name ADD MASKED WITH (FUNCTION = 'partial(1,"XXXX",1)');
