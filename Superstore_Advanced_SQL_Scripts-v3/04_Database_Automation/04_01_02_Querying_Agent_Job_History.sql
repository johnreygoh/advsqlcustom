-- Topic 4.1 | Example 2: Querying Recent Job Execution History
SELECT j.name AS JobName, h.step_name, h.run_date,
       CASE h.run_status WHEN 1 THEN 'Succeeded' WHEN 0 THEN 'Failed' ELSE 'Other' END AS Status
FROM msdb.dbo.sysjobs j INNER JOIN msdb.dbo.sysjobhistory h ON j.job_id = h.job_id
WHERE h.step_id > 0 ORDER BY h.instance_id DESC;
