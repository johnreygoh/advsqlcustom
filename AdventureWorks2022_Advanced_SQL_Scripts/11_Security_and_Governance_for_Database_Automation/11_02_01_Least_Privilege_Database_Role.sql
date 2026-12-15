-- Topic 11.2 | Example 1: Least-Privilege Custom Database Role
USE AdventureWorks2022;
CREATE ROLE SalesReadOnlyRole;
GRANT SELECT ON SCHEMA::Sales TO SalesReadOnlyRole;
