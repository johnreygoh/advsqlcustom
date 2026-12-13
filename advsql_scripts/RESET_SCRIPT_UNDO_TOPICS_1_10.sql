-- RESET SCRIPT to UNDO Topics 1-10
USE AdventureWorks2022;
GO
SET NOCOUNT ON;

-- 1. Drop SQL Graph Edges & Nodes (Topic 3 — edges must be dropped before nodes)
DROP TABLE IF EXISTS dbo.Purchased;
DROP TABLE IF EXISTS dbo.CustomerNode;
DROP TABLE IF EXISTS dbo.ProductNode;

-- 2. Drop Custom Demo Tables from Topics 4 & 9 (preserves native dbo.ErrorLog)
DROP TABLE IF EXISTS dbo.SalesOrderAuditJson;
DROP TABLE IF EXISTS dbo.AppErrorLog;

-- 3. Drop All Demo Stored Procedures from Topics 5, 6, 7, 8, 9 & 10
DROP PROCEDURE IF EXISTS dbo.usp_SearchProducts;
DROP PROCEDURE IF EXISTS dbo.usp_SearchOrders;
DROP PROCEDURE IF EXISTS dbo.usp_GetTopProductsByCategory;
DROP PROCEDURE IF EXISTS dbo.usp_CalculateOrderDiscount;
DROP PROCEDURE IF EXISTS dbo.usp_LogPriceCheck;
DROP PROCEDURE IF EXISTS dbo.usp_InspectProduct;
DROP PROCEDURE IF EXISTS dbo.usp_GetDiscountedOrderSummary;
DROP PROCEDURE IF EXISTS dbo.usp_GetOrderDetailsBundle;
DROP PROCEDURE IF EXISTS dbo.usp_GetCustomerOrdersWithCount;
DROP PROCEDURE IF EXISTS dbo.usp_GetEmployeeDirectory;
DROP PROCEDURE IF EXISTS dbo.usp_PreviewPriceUpdates;
DROP PROCEDURE IF EXISTS dbo.usp_CalculateCartTotal;
DROP PROCEDURE IF EXISTS dbo.usp_ProcessLargeTVP;
DROP PROCEDURE IF EXISTS dbo.usp_GetOrdersByTerritory;
DROP PROCEDURE IF EXISTS dbo.usp_GetOrdersByCustomer;
DROP PROCEDURE IF EXISTS dbo.usp_GetOrdersRecompile;
DROP PROCEDURE IF EXISTS dbo.usp_GetOrdersOptimizeUnknown;
DROP PROCEDURE IF EXISTS dbo.usp_GetOrdersLocalVar;
DROP PROCEDURE IF EXISTS dbo.usp_TestErrorDiagnostics;
DROP PROCEDURE IF EXISTS dbo.usp_ValidateDiscount;
DROP PROCEDURE IF EXISTS dbo.usp_LogError;
DROP PROCEDURE IF EXISTS dbo.usp_CriticalPriceUpdate;
DROP PROCEDURE IF EXISTS dbo.usp_SafeUpdateProductPrice;

-- 4. Drop User-Defined Table Types (Topic 7 — must run after procedures referencing them are dropped)
DROP TYPE IF EXISTS dbo.ProductPriceUpdateType;
DROP TYPE IF EXISTS dbo.OrderLineItemType;
GO

-- 5. Restore Default AdventureWorks2022 Isolation Level Settings (Topic 10)
-- Note: Close any other open SSMS tabs connected to AdventureWorks2022 so ROLLBACK IMMEDIATE doesn't interrupt them.
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'AdventureWorks2022' AND is_read_committed_snapshot_on = 1)
    ALTER DATABASE AdventureWorks2022 SET READ_COMMITTED_SNAPSHOT OFF WITH ROLLBACK IMMEDIATE;

IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'AdventureWorks2022' AND snapshot_isolation_state = 1)
    ALTER DATABASE AdventureWorks2022 SET ALLOW_SNAPSHOT_ISOLATION OFF;
GO

PRINT 'Topics 1–10 reset complete. Native AdventureWorks2022 objects preserved.';