-- Example 1: Inspecting Cached Procedure Plans and Execution Counts
SELECT 
    OBJECT_NAME(ps.object_id) AS ProcedureName,
    ps.execution_count,
    ps.total_worker_time / 1000 AS TotalCpuMs,
    qp.query_plan
FROM sys.dm_exec_procedure_stats ps
CROSS APPLY sys.dm_exec_query_plan(ps.plan_handle) qp
WHERE ps.database_id = DB_ID();
