-- Topic 4.2 | Example 2: Creating Queues & Services
USE Superstore;
CREATE QUEUE dbo.ReturnInitiatorQueue;
CREATE QUEUE dbo.ReturnTargetQueue;
CREATE SERVICE [//Superstore/Returns/InitiatorService] ON QUEUE dbo.ReturnInitiatorQueue;
CREATE SERVICE [//Superstore/Returns/TargetService] ON QUEUE dbo.ReturnTargetQueue ([//Superstore/Returns/Contract]);
