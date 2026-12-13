-- Example 1: Shredding a JSON Array with an Explicit WITH Schema
DECLARE @Json NVARCHAR(MAX) = N'[
  {"ProductID": 776, "Qty": 2},
  {"ProductID": 777, "Qty": 5}
]';

SELECT j.ProductID, p.Name, j.Qty
FROM OPENJSON(@Json) WITH (
    ProductID INT '$.ProductID',
    Qty INT '$.Qty'
) AS j
JOIN Production.Product p ON j.ProductID = p.ProductID;
