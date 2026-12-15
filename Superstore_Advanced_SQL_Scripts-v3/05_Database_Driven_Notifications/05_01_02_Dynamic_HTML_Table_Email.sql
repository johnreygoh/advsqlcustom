-- Topic 5.1 | Example 2: Dynamic HTML Table Email Report
USE Superstore;
DECLARE @Html NVARCHAR(MAX) = N'<h3>Negative Profit Alert</h3><table border="1"><tr><th>OrderID</th><th>Profit</th></tr>'
    + CAST((SELECT TOP 5 Order_ID AS td, '', Profit AS td FROM dbo.Orders WHERE Profit < -1000 ORDER BY Profit ASC FOR XML PATH('tr')) AS NVARCHAR(MAX))
    + N'</table>';
EXEC msdb.dbo.sp_send_dbmail @profile_name = 'Superstore_Alerts_Profile', @recipients = 'ops@company.com',
     @subject = 'Daily Negative Profit Summary', @body = @Html, @body_format = 'HTML';
