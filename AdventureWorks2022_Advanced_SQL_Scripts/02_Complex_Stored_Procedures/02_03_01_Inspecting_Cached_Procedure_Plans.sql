-- Topic 2.3 | Example 1: Inspecting Cached Procedure Plans
SELECT OBJECT_NAME(object_id, database_id) AS ProcName, execution_count,
       total_worker_time / execution_count AS AvgCPU_Microseconds
FROM sys.dm_exec_procedure_stats WHERE database_id = DB_ID('AdventureWorks2022');
