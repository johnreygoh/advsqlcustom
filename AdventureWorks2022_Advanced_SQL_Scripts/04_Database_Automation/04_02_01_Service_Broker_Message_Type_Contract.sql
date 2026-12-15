-- Topic 4.2 | Example 1: Defining Message Type & Contract
USE AdventureWorks2022;
CREATE MESSAGE TYPE [//AW/OrderFulfillment/RequestMsg] VALIDATION = WELL_FORMED_XML;
CREATE CONTRACT [//AW/OrderFulfillment/Contract] ([//AW/OrderFulfillment/RequestMsg] SENT BY INITIATOR);
