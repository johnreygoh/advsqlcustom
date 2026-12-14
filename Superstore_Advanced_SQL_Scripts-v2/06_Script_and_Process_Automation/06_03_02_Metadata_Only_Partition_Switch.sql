-- Topic 6.3 | Example 2: Instant Metadata-Only Partition Switch
USE Superstore;
-- Assumes OrdersArchive has identical schema, indexes, and filegroup as Partition 1 of OrdersPartitioned
ALTER TABLE dbo.OrdersPartitioned SWITCH PARTITION 1 TO dbo.OrdersArchive PARTITION 1;
