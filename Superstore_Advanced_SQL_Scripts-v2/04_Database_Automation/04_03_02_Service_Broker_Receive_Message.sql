-- Topic 4.3 | Example 2: Receiving & Processing Queued Messages
USE Superstore;
DECLARE @RecvHandle UNIQUEIDENTIFIER, @RecvBody XML, @MsgType SYSNAME;
RECEIVE TOP (1) @RecvHandle = conversation_handle, @RecvBody = CAST(message_body AS XML), @MsgType = message_type_name
FROM dbo.ReturnTargetQueue;
IF @RecvHandle IS NOT NULL BEGIN END CONVERSATION @RecvHandle; SELECT @RecvBody AS ProcessedReturnPayload; END;
