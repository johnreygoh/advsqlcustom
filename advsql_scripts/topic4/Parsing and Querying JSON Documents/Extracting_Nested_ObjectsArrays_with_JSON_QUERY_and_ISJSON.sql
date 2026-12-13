-- Example 2: Extracting Nested Objects/Arrays with JSON_QUERY and ISJSON
DECLARE @OrderJson NVARCHAR(MAX) = N'{
  "OrderID": 43659,
  "Customer": {"Name": "AW00029825", "Territory": "Southeast"},
  "Items": [{"ProductID": 776, "Qty": 1}, {"ProductID": 777, "Qty": 3}]
}';

SELECT 
    ISJSON(@OrderJson) AS IsValidJson,
    JSON_QUERY(@OrderJson, '$.Customer') AS CustomerObject,
    JSON_QUERY(@OrderJson, '$.Items') AS ItemsArray;
