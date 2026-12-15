-- Topic 8.2 | Example 2: Filtered Unique Index for Cross-Row Uniqueness
USE AdventureWorks2022;
CREATE UNIQUE NONCLUSTERED INDEX UX_ActivePromoCode
ON Production.SpecialOffer (Description) WHERE EndDate IS NULL;
