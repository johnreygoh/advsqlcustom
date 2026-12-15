-- Topic 10.1 | Example 1: Enabling Query Store on Superstore
ALTER DATABASE Superstore SET QUERY_STORE = ON (OPERATION_MODE = READ_WRITE, INTERVAL_LENGTH_MINUTES = 15);
