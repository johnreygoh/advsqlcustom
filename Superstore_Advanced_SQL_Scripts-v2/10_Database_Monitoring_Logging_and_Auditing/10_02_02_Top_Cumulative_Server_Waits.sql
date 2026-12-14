-- Topic 10.2 | Example 2: Top Cumulative Server Wait Bottlenecks
SELECT TOP 5 wait_type, wait_time_ms / 1000.0 AS WaitSec, waiting_tasks_count
FROM sys.dm_os_wait_stats
WHERE wait_type NOT LIKE '%SLEEP%' AND wait_type NOT LIKE 'XE_%'
ORDER BY wait_time_ms DESC;
