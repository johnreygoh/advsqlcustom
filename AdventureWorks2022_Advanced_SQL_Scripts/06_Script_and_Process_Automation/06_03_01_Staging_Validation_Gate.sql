-- Topic 6.3 | Example 1: Staging Validation Gate Before Merge
USE AdventureWorks2022;
SELECT * FROM dbo.StagingCurrencyRate WHERE AverageRate <= 0 OR FromCurrency IS NULL; -- Quarantine check
INSERT INTO Sales.CurrencyRate (CurrencyRateDate, FromCurrencyCode, ToCurrencyCode, AverageRate, EndOfDayRate)
SELECT CurrencyRateDate, FromCurrency, ToCurrency, AverageRate, AverageRate
FROM dbo.StagingCurrencyRate WHERE AverageRate > 0;
