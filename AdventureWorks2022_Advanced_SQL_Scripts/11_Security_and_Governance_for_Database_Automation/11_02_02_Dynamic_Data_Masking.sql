-- Topic 11.2 | Example 2: Masking Employee National IDs (DYNAMIC DATA MASKING)
USE AdventureWorks2022;
ALTER TABLE HumanResources.Employee
ALTER COLUMN NationalIDNumber ADD MASKED WITH (FUNCTION = 'partial(0,"XXXXX",4)');
