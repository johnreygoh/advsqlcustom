-- Example 1: Observing @@TRANCOUNT Behavior in Nested Blocks
SELECT @@TRANCOUNT AS InitialCount; -- 0
BEGIN TRANSACTION OuterTran;
    SELECT @@TRANCOUNT AS AfterOuter; -- 1
    BEGIN TRANSACTION InnerTran;
        SELECT @@TRANCOUNT AS AfterInner; -- 2
    COMMIT TRANSACTION InnerTran; -- Decrements to 1 (not yet durable)
    SELECT @@TRANCOUNT AS AfterInnerCommit; -- 1
COMMIT TRANSACTION OuterTran; -- Decrements to 0 (changes committed)
