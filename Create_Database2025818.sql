
create Database ADE_AUG_2025;


use ADE_AUG_2025

-- MERGE
-- Merge Insert & Update together
-- Merge Insert & delete together
-- Sync two tables


--UPSERT --- INSERT ELSE UPDATE
--SCD TYPE-1

SELECT * FROM [dbo].[CutomerDetails]
select * from [dbo].[SrcCutomerDetails]


CREATE TABLE [dbo].[SrcCutomerDetails](
	[CustId] [smallint] ,
	[CustName] [varchar](200) ,
	[CustCity] [varchar](200) ,
	Phone_Number VARCHAR(20),
	[ProdPurchaseDate] [date] ,
	[ProdQty] [tinyint] ,
	[ProdPrice] [decimal](6, 2) 
)


CREATE TABLE [dbo].[TgtCutomerDetails](
	[CustId] [smallint] ,
	[CustName] [varchar](200) ,
	[CustCity] [varchar](200) ,
	Phone_Number VARCHAR(20),
	[ProdPurchaseDate] [date] ,
	[ProdQty] [tinyint] ,
	[ProdPrice] [decimal](6, 2) 
)


SELECT * FROM [SrcCutomerDetails]

SELECT * FROM [TgtCutomerDetails]

INSERT INTO [SrcCutomerDetails] (custId,CustName,CustCity,Phone_Number,ProdPurchaseDate,ProdQty,ProdPrice) 
VALUES (1001,'Pratik Patil','Pune','9980782390','8/18/2025',1,2345.89)

INSERT INTO [SrcCutomerDetails] (custId,CustName,CustCity,Phone_Number,ProdPurchaseDate,ProdQty,ProdPrice) 
VALUES (1002,'Summet Katariya','Mumbai','6789231490','8/17/2025',2,1250.6)

INSERT INTO [SrcCutomerDetails] (custId,CustName,CustCity,Phone_Number,ProdPurchaseDate,ProdQty,ProdPrice) 
VALUES (1003,'Ravi Kumar','Chennai','9087563412','8/17/2025',2,	1350.6)


MERGE INTO [TgtCutomerDetails] tgt
USING [SrcCutomerDetails] src
ON (src.custId = tgt.custId)
WHEN NOT MATCHED THEN
INSERT  (custId,CustName,CustCity,Phone_Number,ProdPurchaseDate,ProdQty,ProdPrice) 
VALUES (src.custId,src.CustName,src.CustCity,src.Phone_Number,src.ProdPurchaseDate,src.ProdQty,src.ProdPrice)
WHEN MATCHED THEN 
UPDATE SET tgt.CustCity = src.CustCity, tgt.Phone_Number=src.Phone_Number;


TRUNCATE TABLE [SrcCutomerDetails]

INSERT INTO [SrcCutomerDetails] (custId,CustName,CustCity,Phone_Number,ProdPurchaseDate,ProdQty,ProdPrice) 
VALUES (1004,'Pankaj Gelhot','Kolkata','8905768990','8/17/2025',2,1350.6)
INSERT INTO [SrcCutomerDetails] (custId,CustName,CustCity,Phone_Number,ProdPurchaseDate,ProdQty,ProdPrice) 
VALUES (1005,'Kirti Singh','Pune','8909756389','8/17/2025',3,1450.6)
INSERT INTO [SrcCutomerDetails] (custId,CustName,CustCity,Phone_Number,ProdPurchaseDate,ProdQty,ProdPrice) 
VALUES (1002,'Summet Katariya','Mumbai','9890876745','8/17/2025',2,1250.6)


TRUNCATE TABLE [SrcCutomerDetails]

INSERT INTO [SrcCutomerDetails] (custId,CustName,CustCity,Phone_Number,ProdPurchaseDate,ProdQty,ProdPrice) 
VALUES (1004,'Pankaj Gelhot','Chennai','8905768990','8/17/2025',2,1350.6)

INSERT INTO [SrcCutomerDetails] (custId,CustName,CustCity,Phone_Number,ProdPurchaseDate,ProdQty,ProdPrice) 
VALUES (1007,'Swati Patil','Pune','9999999999','8/8/2025',1,5555)


