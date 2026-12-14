-- Topic 6.2 | Example 1: CSV Ingestion via BULK INSERT
USE Superstore;
CREATE TABLE dbo.StagingReturns (Returned NVARCHAR(10), Order_ID NVARCHAR(30));
BULK INSERT dbo.StagingReturns FROM 'C:\Temp\NewReturns.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, TABLOCK);
