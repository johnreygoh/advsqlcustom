-- Example 2: Expanding Embedded JSON Column Data via CROSS APPLY
WITH OrderPayloads AS (
    SELECT 43659 AS SalesOrderID, N'{"Carrier":"UPS","Tracking":"1Z999AA101"}' AS MetaJson
    UNION ALL
    SELECT 43660, N'{"Carrier":"FedEx","Tracking":"784512009"}'
)
SELECT o.SalesOrderID, meta.Carrier, meta.Tracking
FROM OrderPayloads o
CROSS APPLY OPENJSON(o.MetaJson) WITH (
    Carrier VARCHAR(20) '$.Carrier',
    Tracking VARCHAR(30) '$.Tracking'
) AS meta;
