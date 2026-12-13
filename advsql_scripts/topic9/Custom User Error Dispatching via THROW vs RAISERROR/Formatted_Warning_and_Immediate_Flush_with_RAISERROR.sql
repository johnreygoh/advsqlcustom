-- Example 2: Formatted Warning & Immediate Flush with RAISERROR
DECLARE @ProductID INT = 776, @MinPrice MONEY = 100.00;
DECLARE @PriceText VARCHAR(20) = FORMAT(@MinPrice, 'N2');

RAISERROR('Validating ProductID %d against minimum threshold $%s...', 10, 1, @ProductID, @PriceText) WITH NOWAIT;

--RAISERROR substitution parameters only accept 
--integer (tinyint, smallint, int, bigint) and 
--string (char, varchar, nchar, nvarchar) data types. 
--It does not support MONEY, DECIMAL, or FLOAT directly, 
--nor does it support %f format specifiers.