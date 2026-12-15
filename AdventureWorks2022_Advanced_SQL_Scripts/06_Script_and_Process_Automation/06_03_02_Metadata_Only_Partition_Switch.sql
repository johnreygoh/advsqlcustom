-- Topic 6.3 | Example 2: Instant Metadata-Only Partition Switch
USE AdventureWorks2022;
-- Assumes SalesArchive has identical schema, indexes, and filegroup as Partition 1 of SalesPartitioned
ALTER TABLE dbo.SalesPartitioned SWITCH PARTITION 1 TO dbo.SalesArchive PARTITION 1;
