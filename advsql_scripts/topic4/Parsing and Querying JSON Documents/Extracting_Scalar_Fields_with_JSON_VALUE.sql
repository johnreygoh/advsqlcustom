-- Example 1: Extracting Scalar Fields with JSON_VALUE
DECLARE @OrderJson NVARCHAR(MAX) = N'{
  "OrderID": 43659,
  "Customer": {"Name": "AW00029825", "Territory": "Southeast"},
  "Items": [{"ProductID": 776, "Qty": 1}, {"ProductID": 777, "Qty": 3}]
}';

SELECT 
    JSON_VALUE(@OrderJson, '$.OrderID') AS OrderID,
    JSON_VALUE(@OrderJson, '$.Customer.Territory') AS Territory;
