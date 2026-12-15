-- Topic 9.1 | Example 2: Fixing Implicit Conversion Warnings
USE Superstore;
-- Assuming Order_ID is NVARCHAR(30); passing N'CA-2016-152156' avoids Convert_Implicit index scans
SELECT Order_ID, Product_Name, Sales, Profit FROM dbo.Orders WHERE Order_ID = N'CA-2016-152156';
