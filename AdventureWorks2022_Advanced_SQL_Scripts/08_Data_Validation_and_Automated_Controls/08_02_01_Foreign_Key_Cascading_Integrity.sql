-- Topic 8.2 | Example 1: Foreign Key with Cascading Integrity Rules
USE AdventureWorks2022;
CREATE TABLE dbo.PromoHeader (PromoID INT PRIMARY KEY, PromoCode VARCHAR(20) UNIQUE);
CREATE TABLE dbo.PromoItems (
    PromoItemID INT PRIMARY KEY,
    PromoID INT NOT NULL REFERENCES dbo.PromoHeader(PromoID) ON DELETE CASCADE
);
