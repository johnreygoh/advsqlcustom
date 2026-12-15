-- Topic 4.3 | Example 1: Sending an Asynchronous Dialog Message
USE Superstore;
DECLARE @DlgHandle UNIQUEIDENTIFIER, @Msg XML = N'<ReturnOrderID>CA-2014-143336</ReturnOrderID>';
BEGIN DIALOG CONVERSATION @DlgHandle
    FROM SERVICE [//Superstore/Returns/InitiatorService]
    TO SERVICE N'//Superstore/Returns/TargetService'
    ON CONTRACT [//Superstore/Returns/Contract] WITH ENCRYPTION = OFF;
SEND ON CONVERSATION @DlgHandle MESSAGE TYPE [//Superstore/Returns/RequestMsg] (@Msg);
