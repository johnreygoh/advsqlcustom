-- Topic 10.1 | Example 2: Identifying Top Resource-Consuming Queries
USE AdventureWorks2022;
SELECT TOP 5 q.query_id, qt.query_sql_text, rs.avg_duration / 1000.0 AS AvgDurationMs
FROM sys.query_store_query q
JOIN sys.query_store_query_text qt ON q.query_text_id = qt.query_text_id
JOIN sys.query_store_plan p ON q.query_id = p.query_id
JOIN sys.query_store_runtime_stats rs ON p.plan_id = rs.plan_id
ORDER BY rs.avg_duration DESC;
