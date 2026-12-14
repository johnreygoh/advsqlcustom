-- Topic 11.3 | Example 2: Binding the Security Policy to dbo.Orders
USE Superstore;
CREATE SECURITY POLICY Security.SuperstoreRegionPolicy
ADD FILTER PREDICATE Security.fn_RegionPredicate(Region) ON dbo.Orders
WITH (STATE = ON);
