-- Topic 10.2 | Example 1: Live Active Requests & Blocking Chains
SELECT r.session_id, r.blocking_session_id, r.status, r.wait_type, r.wait_time, t.text AS RunningSQL
FROM sys.dm_exec_requests r CROSS APPLY sys.dm_exec_sql_text(r.sql_handle) t
WHERE r.session_id <> @@SPID;
