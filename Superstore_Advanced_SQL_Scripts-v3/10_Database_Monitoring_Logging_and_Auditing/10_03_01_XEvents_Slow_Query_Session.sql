-- Topic 10.3 | Example 1: Creating a Slow-Query Capture Session (> 2 Seconds)
CREATE EVENT SESSION [Superstore_SlowQueries] ON SERVER
ADD EVENT sqlserver.sql_batch_completed (
    ACTION (sqlserver.sql_text, sqlserver.database_name)
    WHERE ([duration] > 2000000 AND [sqlserver].[database_name] = N'Superstore')
)
ADD TARGET package0.ring_buffer;
ALTER EVENT SESSION [Superstore_SlowQueries] ON SERVER STATE = START;
