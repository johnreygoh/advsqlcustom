-- Example 2: Clearing Cache for a Specific Plan Handle During Testing
SELECT cp.plan_handle, st.text
FROM sys.dm_exec_cached_plans cp
CROSS APPLY sys.dm_exec_sql_text(cp.plan_handle) st
WHERE st.text LIKE '%usp_GetOrdersByTerritory%';

-- Pass a retrieved plan_handle to evict just that single plan:
-- DBCC FREEPROCCACHE (0x05000500...);
