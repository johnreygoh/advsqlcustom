-- Example 1: Row-by-Row Cursor Anti-Pattern (Slow)
DECLARE @ProdID INT, @Price MONEY;
DECLARE cur CURSOR LOCAL FAST_FORWARD FOR
    SELECT TOP 10 ProductID, ListPrice FROM Production.Product WHERE ListPrice > 0;

OPEN cur;
FETCH NEXT FROM cur INTO @ProdID, @Price;
WHILE @@FETCH_STATUS = 0
BEGIN
    -- Processes one row per iteration
    SELECT @ProdID AS ProductID, @Price * 1.05 AS AdjustedPrice;
    FETCH NEXT FROM cur INTO @ProdID, @Price;
END
CLOSE cur; DEALLOCATE cur;
