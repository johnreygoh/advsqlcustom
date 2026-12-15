-- Topic 5.1 | Example 2: Dynamic HTML Table Email Report
USE AdventureWorks2022;
DECLARE @Html NVARCHAR(MAX) = N'<h3>Low Stock Report</h3><table border="1"><tr><th>ProductID</th><th>Qty</th></tr>'
    + CAST((SELECT TOP 5 ProductID AS td, '', Quantity AS td FROM Production.ProductInventory WHERE Quantity < 10 FOR XML PATH('tr')) AS NVARCHAR(MAX))
    + N'</table>';
EXEC msdb.dbo.sp_send_dbmail @profile_name = 'AW_Alerts_Profile', @recipients = 'ops@company.com',
     @subject = 'Daily Low Stock Summary', @body = @Html, @body_format = 'HTML';
