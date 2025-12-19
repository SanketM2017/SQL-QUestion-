--SQL  (Structured Query Language)
--PLSQL ( Procedural Language - Structured Query Language)
  -- Store Procedure
  -- User Define Function / Store Function
  -- While Loop / IF
  -- Cursor
  -- Trigger
  -- Package
  -- Error Handling


BEGIN
	PRINT 'Hello Everyone Good Morning!'
	CREATE TABLE ProcTab (Val1 DECIMAL(10,2),Val2 DECIMAL(10,2),SumOfVal DECIMAL(12,2) )
	PRINT 'Table Created Successfully'
	INSERT INTO ProcTab (Val1,Val2) VALUES (35767.89,54364664.90)
	PRINT 'Values inserted  Successfully'
END 


select * from ProcTab
SELECT * FROM [dbo].[CustomerInfoPune]
SELECT * FROM [dbo].[CutomerDetails]

-- Store Procedure
-- Store Procedure is reusable database object.
-- We can create it once and use it multiple times.
-- Store Produre will be used to perform database operation.

CREATE OR ALTER PROCEDURE ProcWelComeMsg
AS
BEGIN
	PRINT 'Hello Everyone Good Morning'
END

--Step 1: Compile the Store Proc
-- Step 2 : Execution

EXECUTE ProcWelComeMsg

-- Soter Proc With Parameters

CREATE OR ALTER PROCEDURE ProcWelComeMsg @GuestName VARCHAR(200), @WelcomeMsg VARCHAR(200)
AS
BEGIN
	PRINT 'Hello ' + @GuestName + ' ' +@WelcomeMsg
END


EXECUTE ProcWelComeMsg 'Tushar', 'Good Morning!'
EXECUTE ProcWelComeMsg 'Kiran', 'Good Day!'



--- IF ELSE IF .... ELSE IF.... ELSE END


CREATE OR ALTER PROCEDURE ProcWelComeMsg @GuestName VARCHAR(200), @WelcomeMsg VARCHAR(200)
AS
BEGIN
	IF @GuestName = 'Guest'
		PRINT 'Hello ' + @GuestName + 'Welcome'
	ELSE 
		PRINT 'Hello ' + @GuestName + 'Good Morning!'
END


EXECUTE ProcWelComeMsg 'Kiran', 'Good Day!'


--if kiran=guest  --> False
--- IF ELSE IF .... ELSE IF.... ELSE END

EXECUTE ProcWelComeMsg 'Guest', 'Good Day!'


CREATE OR ALTER PROCEDURE ProcWelComeMsg @GuestName VARCHAR(200), @WelcomeMsg VARCHAR(200)
AS
BEGIN
	 PRINT 'Store Proc Execution Started!'

		IF @GuestName = 'Harsha'
		BEGIN
			PRINT 'Hello ' + @GuestName + 'Good Morning!'
		END
		ELSE IF  @GuestName = 'Guest'
			BEGIN
				PRINT 'Hello ' + @GuestName + 'Welcome!'
			END
		ELSE 
		BEGIN
			PRINT 'Hello ' + @GuestName + ' Bad Morning!'
		END

	PRINT 'Store Proc Execution is Over!'
END

EXECUTE ProcWelComeMsg 'Kiran', 'Good Day!'
-- 83,89,91

-- WHILE LOOP
CREATE OR ALTER PROCEDURE ProcWhileLoop @StartVal INT, @EndVal INT
AS
BEGIN
	 PRINT 'Start Value:' + @StartVal
	 PRINT 'End Value:' + @EndVal
END


CREATE OR ALTER PROCEDURE ProcWhileLoop @StartVal INT, @EndVal INT
AS
BEGIN
	 PRINT 'Start Value:' + CAST(@StartVal AS VARCHAR)
	 PRINT 'End Value:' + CAST(@EndVal AS VARCHAR)
		 WHILE @StartVal <= @EndVal
		 BEGIN 
		   SET @StartVal = @StartVal +1
		   PRINT @StartVal
		   PRINT 'End of the SP'
		 END
END

EXEC ProcWhileLoop 10,1

--? 11 times end of sp 
-- 114,115, 120
-- 114,115




CREATE OR ALTER PROCEDURE ProcWhileLoop @StartVal INT, @EndVal INT
AS
BEGIN
	 PRINT 'Start Value:' + CAST(@StartVal AS VARCHAR)
	 PRINT 'End Value:' + CAST(@EndVal AS VARCHAR)
		 WHILE @StartVal <= @EndVal
		 BEGIN 
			PRINT @StartVal
			SET @StartVal = @StartVal + 2
			PRINT 'In While Loop'
		 END
	PRINT 'End of the Store Proc'
END

EXEC ProcWhileLoop 5,15

--- 135,136, [7,9,11,13,15 ] --- 143
--- 135,136, [5,141,7,141,9,141,11,141,13,141,15,141 ] --- 143


CREATE OR ALTER PROCEDURE ProcWhileLoop @StartVal INT, @EndVal INT
AS
BEGIN
	 PRINT 'Start Value:' + CAST(@StartVal AS VARCHAR)
	 PRINT 'End Value:' + CAST(@EndVal AS VARCHAR)
		 WHILE @StartVal <= @EndVal
		 BEGIN 
			INSERT INTO ProcTab VALUES( @StartVal,@EndVal,@StartVal + @EndVal)
			SET @StartVal = @StartVal + 1
		 END
	PRINT 'End of the Store Proc'
END

EXEC ProcWhileLoop 1,100
SELECT * FROM ProcTab

TRUNCATE TABLE ProcTab

--- Dynamic SQL

--Store Prodecure 1

-- Pass the DatabaseName, SchemaName, Table Name
-- TRUNCATE THE TABLE
-- Validation
--SELECT * FROM [ADE_AUG_2025].[dbo].[BankTransactions]
--proce  @dbname, @shcema , tabename
--truncate table @dbname.@shcema.tabename

--end proc

-- Proc2
-- two parameter @ StartDate , @ EndDate

--Number of Working Days
--8-Sep - 12-Sep -----> 5
--7-Sep to 13-Sep  ----> 5
--13-Sep to 16-Sep ----2 Days

-- Store Function
-- Difference between Store Proc & Store Function


--- Store Function


CREATE OR ALTER FUNCTION FunSum ( @val1 INT, @val2 INT)
RETURNS INT
AS
BEGIN
	RETURN @val1 + @val2
END 

SELECT [DBO].FunSum(12,89)

select *, [DBO].FunSum(Val1,Val2) as SumOfValues from ProcTab

SELECT UPPER('Hello')

/* SYNTAX OF UDF

CREATE FUNCTION function_name(parameter1 datatype, parameter2 datatype, ...)
RETURNS datatype
[characteristics]
BEGIN
    -- Function body (SQL statements)
    DECLARE variable_name datatype;
    SET variable_name = expression;
    -- ... other SQL statements ...
    RETURN value;
END;

*/





select *,  from ProcTab




















