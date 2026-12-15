-- Topic 6.2 | Example 1: CSV Ingestion via BULK INSERT
USE AdventureWorks2022;
CREATE TABLE dbo.StagingCurrencyRate (CurrencyRateDate DATE, FromCurrency NCHAR(3), ToCurrency NCHAR(3), AverageRate MONEY);
BULK INSERT dbo.StagingCurrencyRate FROM 'C:\Temp\Rates.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, TABLOCK);
