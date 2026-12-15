-- Topic 4.3 | Example 1: Sending an Asynchronous Dialog Message
USE AdventureWorks2022;
DECLARE @DlgHandle UNIQUEIDENTIFIER, @Msg XML = N'<OrderID>43659</OrderID>';
BEGIN DIALOG CONVERSATION @DlgHandle
    FROM SERVICE [//AW/OrderFulfillment/InitiatorService]
    TO SERVICE N'//AW/OrderFulfillment/TargetService'
    ON CONTRACT [//AW/OrderFulfillment/Contract] WITH ENCRYPTION = OFF;
SEND ON CONVERSATION @DlgHandle MESSAGE TYPE [//AW/OrderFulfillment/RequestMsg] (@Msg);
