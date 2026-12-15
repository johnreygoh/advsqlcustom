SELECT 
    OBJECT_NAME(st.objectid, st.dbid) AS ProcName,
    qs.execution_count,
    qs.total_worker_time / qs.execution_count AS AvgCPU_Microseconds,
    SUBSTRING(
        st.text,
        (qs.statement_start_offset / 2) + 1,
        ((CASE qs.statement_end_offset
            WHEN -1 THEN DATALENGTH(st.text)
            ELSE qs.statement_end_offset
          END - qs.statement_start_offset) / 2) + 1
    ) AS StatementText
FROM sys.dm_exec_query_stats AS qs
CROSS APPLY sys.dm_exec_sql_text(qs.sql_handle) AS st
WHERE st.dbid = DB_ID('Superstore');