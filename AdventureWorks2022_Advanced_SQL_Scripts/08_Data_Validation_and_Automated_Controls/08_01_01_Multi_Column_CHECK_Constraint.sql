-- Topic 8.1 | Example 1: Multi-Column CHECK Constraint
USE AdventureWorks2022;
ALTER TABLE Production.Product WITH CHECK
ADD CONSTRAINT CK_Product_ValidSellWindow CHECK (SellEndDate IS NULL OR SellEndDate >= SellStartDate);
