/* Topic 6.1 | Example 1: Querying & Exporting via Invoke-Sqlcmd (Run in PowerShell 7+)
Invoke-Sqlcmd -ServerInstance "localhost" -Database "Superstore" `
    -Query "SELECT Region, COUNT(*) AS Orders, SUM(Sales) AS TotalSales FROM dbo.Orders GROUP BY Region" |
    Export-Csv -Path "C:\Temp\Superstore_RegionalSales.csv" -NoTypeInformation
*/
