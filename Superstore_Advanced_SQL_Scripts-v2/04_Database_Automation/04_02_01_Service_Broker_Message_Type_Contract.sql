-- Topic 4.2 | Example 1: Defining Message Type & Contract
USE Superstore;
CREATE MESSAGE TYPE [//Superstore/Returns/RequestMsg] VALIDATION = WELL_FORMED_XML;
CREATE CONTRACT [//Superstore/Returns/Contract] ([//Superstore/Returns/RequestMsg] SENT BY INITIATOR);
