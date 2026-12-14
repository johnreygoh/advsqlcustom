-- Topic 11.2 | Example 1: Least-Privilege Custom Database Role
USE Superstore;
CREATE ROLE SalesAnalystReadOnly;
GRANT SELECT ON dbo.Orders TO SalesAnalystReadOnly;
GRANT SELECT ON dbo.Returns TO SalesAnalystReadOnly;
