/* Topic 6.1 | Example 2: Automated Integrity Check (DBCC CHECKDB) via sqlcmd CLI
sqlcmd -S localhost -d AdventureWorks2022 -E -Q "DBCC CHECKDB('AdventureWorks2022') WITH NO_INFOMSGS;"
*/
DBCC CHECKDB('AdventureWorks2022') WITH NO_INFOMSGS;
