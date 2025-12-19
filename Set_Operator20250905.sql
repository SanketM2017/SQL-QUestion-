







/*
SET OPERATOR 

UNION
UNION ALL
INTERSECT
MINUS / EXCEPT

--SUBQUERY
*/
--5% -10%
-- Using Set Operators we can combine the result of more than 1 query.
-- Number of columns should matched in both sql select statement. and also their sequence datatype should be same







SELECT * FROM [dbo].[IndianODITeam]

SELECT * FROM [dbo].[IndiaT20]


---------- UNION ALL


SELECT PLAYER_ID,PLAYER_NAME, PlayerODIRanking FROM  [dbo].[IndianODITeam]
UNION ALL
SELECT PLAYER_ID,PLAYER_NAME FROM [dbo].[IndiaT20]


SELECT PLAYER_ID, PLAYER_NAME, PlayerODIRanking FROM [dbo].[IndianODITeam]
UNION ALL
SELECT PLAYER_ID,PLAYER_NAME, NULL AS T20Rank FROM [dbo].[IndiaT20]


SELECT PLAYER_ID, PLAYER_NAME FROM  [dbo].[IndianODITeam]
UNION ALL
SELECT PLAYER_ID,PLAYER_NAME FROM [dbo].[IndiaT20]


SELECT  PLAYER_NAME, PLAYER_ID FROM  [dbo].[IndianODITeam]
UNION ALL
SELECT PLAYER_ID,PLAYER_NAME FROM [dbo].[IndiaT20]   ---Data type Properly sequence this Query



SELECT  PLAYER_NAME, cast( PLAYER_ID as varchar(50)) FROM  [dbo].[IndianODITeam]
UNION ALL
SELECT cast( PLAYER_ID as varchar(50)),PLAYER_NAME FROM [dbo].[IndiaT20]


-- UNION ALL
-- It will combine the result of two SELECT statements
-- It will not remove duplicates
-- It will not sort the data.

SELECT PLAYER_ID, PLAYER_NAME FROM  [dbo].[IndianODITeam]
UNION ALL
SELECT PLAYER_ID,PLAYER_NAME FROM [dbo].[IndiaT20]


-- UNION
-- It will combine the result of two SELECT statements
-- It will remove duplicates
-- It will sort the data.

SELECT PLAYER_ID, PLAYER_NAME FROM  [dbo].[IndianODITeam]
UNION
SELECT PLAYER_ID,PLAYER_NAME FROM [dbo].[IndiaT20]



-- INTERSECT
-- It will combine the result of two SELECT statements and give us the common records/ rows of two SELECT statement
-- It will remove duplicates
-- It will sort the data.

SELECT PLAYER_ID, PLAYER_NAME FROM  [dbo].[IndianODITeam]
INTERSECT
SELECT PLAYER_ID,PLAYER_NAME FROM [dbo].[IndiaT20]


-- EXCEPT
-- It will combine the result of two SELECT statements and It will return the result set which only part of 1st query result and not part of 2nd query result.
-- It will remove duplicates
-- It will sort the data.

SELECT PLAYER_ID, PLAYER_NAME FROM  [dbo].[IndianODITeam]
except
SELECT PLAYER_ID,PLAYER_NAME FROM [dbo].[IndiaT20]


SELECT PLAYER_ID,PLAYER_NAME FROM [dbo].[IndiaT20]
except
SELECT PLAYER_ID, PLAYER_NAME FROM  [dbo].[IndianODITeam]






( 
SELECT PLAYER_ID, PLAYER_NAME FROM  [dbo].[IndianODITeam]
	except
SELECT PLAYER_ID,PLAYER_NAME FROM [dbo].[IndiaT20] 
)
UNION 
(
SELECT PLAYER_ID,PLAYER_NAME FROM [dbo].[IndiaT20]
	except
SELECT PLAYER_ID, PLAYER_NAME FROM  [dbo].[IndianODITeam]
)


( 
SELECT PLAYER_ID, PLAYER_NAME FROM  [dbo].[IndianODITeam]
	except
SELECT PLAYER_ID,PLAYER_NAME FROM [dbo].[IndiaT20] 
)
UNION all
(
SELECT PLAYER_ID,PLAYER_NAME FROM [dbo].[IndiaT20]
	except
SELECT PLAYER_ID, PLAYER_NAME FROM  [dbo].[IndianODITeam]
)


--- ORDER BY 

SELECT PLAYER_ID, PLAYER_NAME FROM  [dbo].[IndianODITeam]
UNION
SELECT PLAYER_ID,PLAYER_NAME FROM [dbo].[IndiaT20] ORDER BY PLAYER_NAME


SELECT PLAYER_ID, PLAYER_NAME FROM  [dbo].[IndianODITeam] ORDER BY PLAYER_NAME
UNION
SELECT PLAYER_ID,PLAYER_NAME FROM [dbo].[IndiaT20] 


SELECT PLAYER_ID, PLAYER_NAME FROM  [dbo].[IndianODITeam]
UNION
SELECT PLAYER_ID,PLAYER_NAME FROM [dbo].[IndiaT20] ORDER BY 2 ASC



SELECT PLAYER_ID as PlayerNumber, PLAYER_NAME AS PlyerName FROM  [dbo].[IndianODITeam]
UNION
SELECT PLAYER_ID,PLAYER_NAME FROM [dbo].[IndiaT20] ORDER BY 2 ASC