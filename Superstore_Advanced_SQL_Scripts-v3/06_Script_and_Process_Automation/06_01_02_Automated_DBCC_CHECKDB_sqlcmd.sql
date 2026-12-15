/* Topic 6.1 | Example 2: Automated Integrity Check (DBCC CHECKDB) via sqlcmd CLI
sqlcmd -S localhost -d Superstore -E -Q "DBCC CHECKDB('Superstore') WITH NO_INFOMSGS;"
*/
DBCC CHECKDB('Superstore') WITH NO_INFOMSGS;
