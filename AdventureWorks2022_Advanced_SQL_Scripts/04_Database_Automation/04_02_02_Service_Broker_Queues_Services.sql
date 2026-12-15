-- Topic 4.2 | Example 2: Creating Queues & Services
USE AdventureWorks2022;
CREATE QUEUE dbo.OrderInitiatorQueue;
CREATE QUEUE dbo.OrderTargetQueue;
CREATE SERVICE [//AW/OrderFulfillment/InitiatorService] ON QUEUE dbo.OrderInitiatorQueue;
CREATE SERVICE [//AW/OrderFulfillment/TargetService] ON QUEUE dbo.OrderTargetQueue ([//AW/OrderFulfillment/Contract]);
