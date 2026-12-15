-- Topic 4.1 | Example 1: Programmatic Job & Schedule Creation (msdb)
USE msdb;
EXEC sp_add_job @job_name = N'AW2022_Nightly_Stats_Refresh';
EXEC sp_add_jobstep @job_name = N'AW2022_Nightly_Stats_Refresh', @step_name = N'UpdateStats',
     @subsystem = N'TSQL', @command = N'EXEC sp_updatestats;', @database_name = N'AdventureWorks2022';
EXEC sp_add_jobserver @job_name = N'AW2022_Nightly_Stats_Refresh';
