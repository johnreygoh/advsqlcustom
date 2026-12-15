-- Topic 8.1 | Example 1: Multi-Column CHECK Constraint
USE Superstore;
ALTER TABLE dbo.Orders WITH CHECK
ADD CONSTRAINT CK_Orders_ValidShipWindow CHECK (Ship_Date >= Order_Date);
