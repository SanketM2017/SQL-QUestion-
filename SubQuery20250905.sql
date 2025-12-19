
--- SubQuery

-- When we write query within another query it can called as subquery.
-- Inner Query

-- Outer Query

--Type of SubQuries

-- Single row subquery
-- Multiple row subquery
-- Co-Related Subquery
-- Nested Subquery
-- Inline View
-- CTE (Common Table Expression )


-- SELECT , FROM, WHERE, HAVING
-- DELETE, UPDATE, MERGE ,INSERT

select * from SrcCutomerDetails

CREATE TABLE [TgtCutomerDetails] (
    CustId INT PRIMARY KEY,
    CustName VARCHAR(50),
    CustCity VARCHAR(50),
    Phone_Number VARCHAR(15),
    ProdPurchaseDate DATE,
    ProdQty INT,
    ProdPrice DECIMAL(10,2),
    Gender CHAR(1)
);


INSERT INTO [TgtCutomerDetails] (CustId, CustName, CustCity, Phone_Number, ProdPurchaseDate, ProdQty, ProdPrice, Gender) VALUES
(1001, 'Pratik Patil', 'Pune', '9980782390', '2025-08-18', 1, 2838.53, 'M'),
(1002, 'Summet Katariya', 'Mumbai', '9890876745', '2025-08-17', 2, 1513.23, 'M'),
(1003, 'Ravi Kumar', 'Chennai', '9087563412', '2025-08-17', 2, 1634.23, 'M'),
(1004, 'Pankaj Gelhot', 'Chennai', '8905768990', '2025-08-17', 2, 1634.23, 'M'),
(1005, 'Kirti Singh', 'Pune', '8909756389', '2025-08-17', 3, 1755.23, 'F'),
(1007, 'Swati Patil', 'Pune', '9999999999', '2025-08-08', 1, 6721.55, 'F'),
(1008, 'Priyanka Pawar', 'Mumbai', '7878787878', '2025-08-30', 2, 9999.12, 'F'),
(1009, 'Sakshi Patil', 'Nashik', '9090909090', '2025-08-25', 1, 1020.60, 'F'),
(1010, 'Dattatray Patil', 'Pune', '9898989898', '2025-08-25', 1, 8990.00, 'M'),
(1011, 'Surabhi Shinde', 'Pune', '7777777777', '2025-08-08', 1, 1250.00, 'F'),
(1012, 'Pavan Kumar', 'Mumbai', '6666666666', '2025-08-15', 1, 3500.00, 'M'),
(1013, 'Adity Kumar', 'Mumabi', '5555555555', '2024-08-30', 1, 4600.50, 'M'),
(1014, 'Sneha Patil', 'Mumbai', '4444444444', '2025-08-30', 1, 6500.00, 'F');


select * from [TgtCutomerDetails]


--Single Row SubQuery
--(>,>=,<,<=,!=,=)
select * from [dbo].[TgtCutomerDetails] where ProdPrice>
(
 select AVG(ProdPrice) from [dbo].[TgtCutomerDetails]
)




---Priyanka Pawar
select * from  [dbo].[TgtCutomerDetails] where CustCity = 
(
select CustCity from [dbo].[TgtCutomerDetails] Where CustName =  'Priyanka Pawar'
)

--Group through displying 
select CustCity, AVG(ProdPrice) As AvgPrice from [dbo].[TgtCutomerDetails] GROUP BY  CustCity


--Multiple Row SubQuery
--(IN, NOT IN , ( >,<,>=,<=) ANY, (<,>,<=,>=) ALL)

select * from  [dbo].[TgtCutomerDetails]  WHERE ProdPrice > ANY
(
select AVG(ProdPrice) As AvgPrice from [dbo].[TgtCutomerDetails] GROUP BY  CustCity
)

select * from [dbo].[TgtCutomerDetails] Where ProdPrice >ALL(
SELECT  AVG(ProdPrice) AS AvgPrice from  [dbo].[TgtCutomerDetails] GROUP BY CustCity
)

--Priyanka Pawar, Pratik patil

select * from [dbo].[TgtCutomerDetails] Where CustCity IN
(
SELECT CustCity from  [dbo].[TgtCutomerDetails] where CustName IN ( 'Priyanka Pawar', 'Pratik Patil')
)



-- Nested Subquery  

--step 1:
   select MAX(ProdPrice) from TgtCutomerDetails

--step 2:

Select CustCity from TgtCutomerDetails  Where ProdPrice = 
 (select MAX(ProdPrice) from TgtCutomerDetails)

--step 3:

Select * from TgtCutomerDetails WHERE CustCity = 
(
    Select CustCity From TgtCutomerDetails Where ProdPrice =

    	( 
				SELECT MAX( ProdPrice ) from [dbo].[TgtCutomerDetails]    
			)
)


Select * from TgtCutomerDetails Where CustCity = 
(
Select CustCity From TgtCutomerDetails Where ProdPrice = 
(
        9999.12 
)
)


select * from TgtCutomerDetails where CustCity = 
(
    'mumbai'
)



--Inline View

select CustCity,Gender,CityGenSmPrice FROM 
(
	SELECT CustCity,Gender, count(*) as CityGenCnt, SUM(ProdPrice) as CityGenSmPrice FROM [dbo].[TgtCutomerDetails]
		GROUP BY CustCity,Gender
) AS CityGenAgg WHERE CityGenSmPrice > 10000

--Select Top 1 CustCity, AVG(ProdPrice) as CityGenAvgPrice from [TgtCutomerDetails]
--Group by CustCity
--Order by 2 desc 


SELECT cust.*,CityGenAvgPrice FROM 
(
	SELECT  CustCity, AVG(ProdPrice) as CityGenAvgPrice FROM [dbo].[TgtCutomerDetails]
	GROUP BY CustCity
) CityWiseAvgPrice  INNER JOIN [dbo].[TgtCutomerDetails] cust
ON (CityWiseAvgPrice.CustCity = cust.CustCity)


---- Co-Related SubQuery
-- Oracle Database we want to delete the CoRealted SubQuery Mostly Use
     --USE--Update the Price on the same Table We want to use 
--Co-Related SubQuery is the SubQuery that contain a reference of the table also Appear the in the outer Query

Select * from [TgtCutomerDetails] outcust where ProdPrice  >
(
Select AVG(ProdPrice) from TgtCutomerDetails InnCust Where outcust.CustCity = InnCust.CustCity
)



Select * from [TgtCutomerDetails] outcust where ProdPrice  >
(
Select AVG(ProdPrice) from TgtCutomerDetails InnCust Where 'Mumbai' = InnCust.CustCity
)


--CTE(Common Table Expression)

WITH CityWiseAvgPrice AS 
(
 	SELECT  CustCity, AVG(ProdPrice) as CityGenAvgPrice FROM [dbo].[TgtCutomerDetails]
	GROUP BY CustCity
)
SELECT *  FROM CityWiseAvgPrice



WITH CityWiseAvgPrice AS 
(
 	SELECT  CustCity, AVG(ProdPrice) as CityGenAvgPrice FROM [dbo].[TgtCutomerDetails]
	GROUP BY CustCity
), CustPuneMumInfo As
 ( 
	SELECT CustId,	CustName,	CustCity FROM [dbo].[TgtCutomerDetails] WHERE CustCity IN ('Pune', 'Mumbai')
 )
SELECT CustId,	CustName,	CustPuneMumInfo.CustCity,CityGenAvgPrice   
FROM CityWiseAvgPrice INNER JOIN  CustPuneMumInfo ON (CityWiseAvgPrice.CustCity =CustPuneMumInfo.CustCity)


