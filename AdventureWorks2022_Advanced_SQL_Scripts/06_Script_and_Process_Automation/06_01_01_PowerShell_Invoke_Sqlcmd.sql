/* Topic 6.1 | Example 1: Querying & Exporting via Invoke-Sqlcmd (Run in PowerShell 7+)
Invoke-Sqlcmd -ServerInstance "localhost" -Database "AdventureWorks2022" `
    -Query "SELECT TOP 10 ProductID, Name, ListPrice FROM Production.Product" |
    Export-Csv -Path "C:\Temp\AW_Products.csv" -NoTypeInformation
*/
