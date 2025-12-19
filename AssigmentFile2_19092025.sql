
									--SQL Assignment No 2--@
--1. Import Survey2023.csv, Survey2024.csv, Survey2025.csv as Survey2023, Survey2024,
--Survey2025 Table. Write T-SQL code predicts the output to get below answers.
--a. Join Survey2023 and Survey2024 on ResponseID and predict the record count
--for each join type: (INNER JOIN, LEFT JOIN, RIGHT JOIN, FULL OUTER JOIN, CROSS
--JOIN)


Select * from [dbo].[Survery2023]
Select * from [dbo].[Survey2024]

Select * from [dbo].[Survey2025]

--INNER JOIN---
SELECT COUNT(*) AS RecordCount
FROM [Survery2023] s1
INNER JOIN [Survey2024] s2 ON s1.ResponseID = s2.ResponseID;

SELECT COUNT(*) AS RecordCount FROM [Survery2023] s1
LEFT JOIN [Survey2024] S2 ON s1.ResponseID = s2.ResponseID

SELECT COUNT(*) AS RecordCount FROM [Survery2023] s1
RIGHT JOIN [Survey2024] S2 ON s1.ResponseID = s2.ResponseID

SELECT COUNT(*) AS RecordCount FROM [Survery2023] s1
FULL JOIN [Survey2024] S2 ON s1.ResponseID = s2.ResponseID

SELECT COUNT(*) AS RecordCount
FROM [Survery2023] s1
CROSS JOIN [Survey2024] s2;

--SELECT COUNT(*) FROM  [Survery2023] INNER JOIN [Survey2024] ON [Survery2023].ResponseID = [Survey2024].ResponseID INNER JOIN [Survey2025] ON [Survey2024].ResponseID = [Survey2025].ResponseID

--b. Join Survey2024 and Survey2025 on ResponseID and predict the record count
--for each join type: (INNER JOIN, LEFT JOIN, RIGHT JOIN, FULL OUTER JOIN, CROSS
--JOIN)
    --INNER JOIN
    SELECT COUNT(*) AS RecordCount
FROM [Survey2024] s1
INNER JOIN [Survey2025] s2 ON s1.ResponseID = s2.ResponseID;

-- LEFT JOIN
SELECT COUNT(*) AS RecordCount
FROM [Survery2023] s1
LEFT JOIN [Survey2024] s2 ON s1.ResponseID = s2.ResponseID;

-- RIGHT JOIN
SELECT COUNT(*) AS RecordCount
FROM [Survery2023] s1
RIGHT JOIN Survey2024 s2 ON s1.ResponseID = s2.ResponseID;

-- FULL OUTER JOIN
SELECT COUNT(*) AS RecordCount
FROM [Survery2023] s1
FULL OUTER JOIN Survey2024 s2 ON s1.ResponseID = s2.ResponseID;

-- CROSS JOIN
SELECT COUNT(*) AS RecordCount
FROM [Survery2023] s1
CROSS JOIN Survey2024 s2;


--c. Join Survey2023, Survey2024 and Survey2025 on ResponseID and predict the
--record count for each join type: (INNER JOIN, LEFT JOIN, RIGHT JOIN, FULL OUTER
--JOIN, CROSS JOIN)

    -- INNER JOIN (all must match)
SELECT COUNT(*) AS RecordCount
FROM [Survery2023] s1
INNER JOIN Survey2024 s2 ON s1.ResponseID = s2.ResponseID
INNER JOIN Survey2025 s3 ON s1.ResponseID = s3.ResponseID;

-- LEFT JOIN (Survey2023 as base)
SELECT COUNT(*) AS RecordCount
FROM [Survery2023] s1
LEFT JOIN Survey2024 s2 ON s1.ResponseID = s2.ResponseID
LEFT JOIN Survey2025 s3 ON s1.ResponseID = s3.ResponseID;


-- CROSS JOIN
SELECT COUNT(*) AS RecordCount
FROM [Survery2023] s1
CROSS JOIN Survey2024 s2
CROSS JOIN Survey2025 s3;


--d. Perform set operation on Survey2023 and Survey2024 table and predict the
--record count for each set operator: (UNION, UNION ALL, INTERSECT, Survey2023
--EXCEPT Survey2024, Survey2024 EXCEPT Survey2023)
        -- UNION (removes duplicates)
SELECT ResponseID FROM [Survery2023]
UNION
SELECT ResponseID FROM Survey2024;

-- UNION ALL (keeps duplicates)
SELECT ResponseID FROM [Survery2023]
UNION ALL
SELECT ResponseID FROM Survey2024;

-- INTERSECT (common rows)
SELECT ResponseID FROM [Survery2023]
INTERSECT
SELECT ResponseID FROM Survey2024;

-- EXCEPT (rows in Survey2023 but not in Survey2024)
SELECT ResponseID FROM [Survery2023]
EXCEPT
SELECT ResponseID FROM Survey2024;

-- EXCEPT (rows in Survey2024 but not in Survey2023)
SELECT ResponseID FROM Survey2024
EXCEPT
SELECT ResponseID FROM [Survery2023];

Select * from [dbo].[Survery2023]
Select * from [dbo].[Survey2024]

--e. Perform set operation on Survey2023, Survey2024 and Survey2025 table and
--predict the record count for each set operator: (UNION, UNION ALL, INTERSECT,
--Survey2023 EXCEPT Survey2024, Survey2024 EXCEPT Survey2023)
-- UNION (removes duplicates)
SELECT ResponseID FROM [Survery2023]
UNION
SELECT ResponseID FROM Survey2024
UNION
SELECT ResponseID FROM Survey2025;

-- UNION ALL (keeps duplicates)
SELECT ResponseID FROM [Survery2023]
UNION ALL
SELECT ResponseID FROM Survey2024
UNION ALL
SELECT ResponseID FROM Survey2025;

-- INTERSECT (common rows in all 3)
SELECT ResponseID FROM [Survery2023]
INTERSECT
SELECT ResponseID FROM Survey2024
INTERSECT
SELECT ResponseID FROM Survey2025;

-- EXCEPT (rows in Survey2023 not in Survey2024)
SELECT ResponseID FROM [Survery2023]
EXCEPT
SELECT ResponseID FROM Survey2024;

-- EXCEPT (rows in Survey2024 not in Survey2023)
SELECT ResponseID FROM Survey2024
EXCEPT
SELECT ResponseID FROM [Survery2023];



--2. Import SalesInfo.csv, StoreInfo.csv, RegionInfo.csv as SalesInfo, StoreInfo, RegionInfo
--Table. Write T-SQL code predicts the output to get below answers.
--a. Write SQL query to get region wise total revenue
  

SELECT 
    st.StoreName,
    SUM(s.Quantity) AS TotalProductsSold,
    SUM(s.Quantity * s.UnitPrice) AS TotalSalesRevenue
FROM SalesInfo s
INNER JOIN StoreInfo st ON s.StoreId = st.StoreId
GROUP BY st.StoreName
ORDER BY TotalSalesRevenue desc;


--b. Write SQL query to get store wise total number of products and total sales
--revenue (sum of Quantity × UnitPrice)
        SELECT 
    st.StoreName,
    SUM(s.Quantity) AS TotalProductsSold,
    SUM(s.Quantity * s.UnitPrice) AS TotalRevenue
FROM SalesInfo s
INNER JOIN StoreInfo st ON s.StoreId = st.StoreId
GROUP BY st.StoreName;


--c. List all products sold in more than one region.
    
    SELECT 
    s.Product AS Product,
    COUNT(DISTINCT r.RegionId) AS RegionCount
FROM SalesInfo s
INNER JOIN StoreInfo st ON s.StoreId = st.StoreId
INNER JOIN RegionInfo r ON st.RegionId = r.RegionId
GROUP BY s.Product
HAVING COUNT(DISTINCT r.RegionId) > 1
ORDER BY s.Product;


    Select * from [dbo].[SalesInfo]
    Select * from [dbo].[RegionInfo]
    Select * from StoreInfo 
 
--3. Import ProductServiceLog.csv and ProductSercielog table and answer the question
--below.
--a) Write a T-SQL query to flag each product as duplicate ('Y') if it appears more than
--once in the service log, and return the result sorted by PROD_NUM and
--SERVICE_DT.
--b) Write a T-SQL query to delete duplicate rows from the ProductServiceLog table,
--keeping only the earliest SERVICE_DT for each PROD_NUM.
Select * from [dbo].[ProductServicelog]




--4. Import FamilyMemberContribution.csv file as FamilyMemberContribution table and
--Write a T-SQL query to calculate each family member's contribution as a percentage of
--their family's total contribution.
   Select * from   [dbo].[FamilyMemberContribution]

   SELECT 
    Family_Member_Name,
    Family,
    Contribution,
    ((Contribution * 100.00 / SUM(Contribution) OVER (PARTITION BY Family)))        
FROM FamilyMemberContribution;


With FamilyMoney as
(
select *, sum(Contribution) over(partition by Family) as Total, count(Contribution) over(partition by Family) as TotalMember
from FamilyMemberContribution
) select *, (Contribution* 100/Total) as PerCentContribution from FamilyMoney

--5. Import BrokenNames.csv to BrokenNames table and Write a T-SQL query to pair the
--rows from the BrokenNames table so that each First_Name is matched with the next
--available Last_Name, and return only rows where both names are not null.
    select * from  [dbo].[Brokennames]

  
WITH FirstName AS ( SELECT First_Name, ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS rn    FROM   [dbo].[Brokennames]
    WHERE   First_Name IS NOT NULL ), 
    LastNames AS ( SELECT  Last_Name, ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS rn 
    FROM   [dbo].[Brokennames]  WHERE  Last_Name IS NOT NULL)SELECT  f.First_Name, l.Last_Name FROM FirstName f INNER JOIN  LastNames l ON f.rn = l.rn;


--6. Import TransactionLogDates.csv and Write a T-SQL query to flag days in the
--TransactionLogDates table where there is a missing daily transaction log (i.e., the
--difference from the previous date is greater than 1 day).
    SELECT * FROM TransactionLogDates;

WITH Dates AS (
    SELECT CAST(CONCAT(column3, '-', column1, '-', column2) AS DATE) AS LogDate
    FROM TransactionLogDates
)
SELECT
    LogDate,
    CASE 
        WHEN LAG(LogDate) OVER (ORDER BY LogDate) IS NULL THEN 'N'
        WHEN DATEDIFF(DAY, LAG(LogDate) OVER (ORDER BY LogDate), LogDate) > 1 THEN 'Y'
        ELSE 'N'
    END AS MissingLogFlag
FROM Dates
ORDER BY LogDate;



SELECT C.*,
CASE WHEN DATEDIFF(DAY,LAGDATE,DATE) = 1 THEN 'N' 
WHEN DATEDIFF(DAY,LAGDATE,DATE) IS NULL THEN 'N'
ELSE 'Y'
END AS FLAG
FROM (SELECT B.*,LAG(DATE) OVER (ORDER BY DATE) LAGDATE FROM 
(SELECT *,CAST(CONCAT(DAY,'-',MONTH,'-',YEAR) AS DATE) DATE FROM TransactionLogDates) B) C;
--7. Import EmployeeDeptSalInfo.csv file to answer the question below.
--a. Write a T-SQL query to find the 3rd highest distinct salary from the
--EmployeeSalary table.
 
 SELECT EMPID, EmpName, Department,Salary
FROM EmployeeDeptSalInfo
WHERE Salary = (
    SELECT MIN(Salary)
    FROM (
        SELECT DISTINCT TOP 3 Salary
        FROM EmployeeDeptSalInfo
        ORDER BY Salary DESC) AS t
);



Select * from EmployeeSalary

--b. Write a T-SQL query to find the 2nd highest distinct salary in each department
--from the EmployeeSalary table.
    Select * from EmployeeDeptSalInfo

    WITH DeptSalaryRank AS
(
    SELECT EmpID,EmpName, Department,
           Salary,
           DENSE_RANK() OVER (PARTITION BY Department ORDER BY Salary DESC) AS SalaryRank
    FROM EmployeeDeptSalInfo
)
SELECT EmpID,EmpName,Department, Salary AS SecondHighestSalary
FROM DeptSalaryRank
WHERE SalaryRank = 2;

--8. Write T-SQL query to delete entire duplicate records from the table.
    WITH CTE AS
(
    SELECT *,
           ROW_NUMBER() OVER (
               PARTITION BY EmpId, EmpName, Department, Salary
               ORDER BY EmpId
           ) AS rn
    FROM EmployeeDeptSalInfo
)
DELETE FROM CTE
WHERE rn > 1;

insert into EmployeeDeptSalInfo(EmpID,EmpName,Department,Salary) values(101,'Rajesh','IT',90000)
--9. Import TravellerDetails.csv to TravellerDetails table and
--Write a T-SQL query to return the list of combinations where each user has not yet
--visited a particular city. find all users and cities they have not traveled too yet.
        Select * from [dbo].[TravellerDate]
        
        SELECT T.TravellerName, C.CityTravelled AS CityYetToTravel
FROM (SELECT DISTINCT TravellerName FROM [TravellerDate]) T
CROSS JOIN (SELECT DISTINCT CityTravelled FROM [TravellerDate]) C
WHERE NOT EXISTS (
    SELECT 1 
    FROM [TravellerDate] V
    WHERE V.TravellerName = T.TravellerName
      AND V.CityTravelled = C.CityTravelled
)
ORDER BY T.TravellerName, C.CityTravelled desc;

-- 10. What are the differences between stored procedures and functions in SQL Server?
    1.Stored Procedure Return Many value using Out Parameter.
    2.It is Cannot be Used directly Select 
    3.It Can use transaction BEGIN/COMMIT/ROLLBACK
    4.It is use Executed with EXEC
    Function:
    1.Function return Single value 
    2.it can be used inside Select
    3.It is not use Transaction
    4.It is Invoked inside the sql

--11. Write a stored procedure to update employee salaries by a specific percentage, where
--the percentage is passed as a parameter.
    CREATE PROCEDURE UpdateSalaryByPercentage
    @PercentIncrease DECIMAL(5,2)
    AS
    BEGIN
    UPDATE Employee
    SET Salary = Salary + (Salary * @PercentIncrease / 100);
    END;

    EXEC UpdateSalaryByPercentage @PercentIncrease = 10;


--12. Write a stored procedure that truncates a table by taking the table name as an input
--parameter from the user
--Note: Use Dynamic SQL
    
    CREATE PROCEDURE TruncateTableDynamic
    @TableName NVARCHAR(128)
AS
BEGIN
    DECLARE @SQL NVARCHAR(MAX);
    SET @SQL = 'TRUNCATE TABLE ' + QUOTENAME(@TableName);
    EXEC sp_executesql @SQL;
END;


--13. Write a user-defined function to calculate the number of working days between a start
--date and an end date, excluding Saturdays and Sundays. The function should take the
--start date and end date as input parameters.

--14. Write a user defined function to calculate the simple interest.
CREATE FUNCTION dbo.SimpleInterest
(
    @Principal DECIMAL(18,2),
    @Rate DECIMAL(5,2),
    @Time INT
)
RETURNS DECIMAL(18,2)
AS
BEGIN
    RETURN (@Principal * @Rate * @Time) / 100;
END;

SELECT dbo.SimpleInterest(5000, 6.5, 2) AS SimpleInterest;



--15. What steps would you take to improve the performance of SQL query that is taking more
--than 30 minutes to execute?
Check execution plan (SET SHOWPLAN_ALL ON)
Create/optimize indexes
Avoid SELECT * → use only required columns
Optimize joins and subqueries
Break large queries into smaller batches
Use partitioning for big tables
Update statistics regularly (UPDATE STATISTICS)
Use stored procedures for caching execution plans

--16. What is the purpose of an index? How can it improve query performance?
Purpose: index in a database is a database object that improves the speed of data retrieval operations on a table
at the cost of additional storage and some overhead on data modification operations (INSERT, UPDATE, DELETE).
How it Improves Query Performance:
   1. Faster Search: Without an index, a query often performs a full table scan (checks every row).
With an index, the database can quickly locate the rows using the indexed columns.
    e.g.  SELECT * FROM Employees WHERE EmployeeID = 1001;
   2. Efficient Sorting:Indexes can store data in sorted order, which speeds up ORDER BY and GROUP BY operations.
   3. Quick Joins:Indexes on join columns help in efficiently combining tables in queries.
  4. Partial Data Retrieval:Indexes allow the database to retrieve only the required columns if it's a covering index.

--a. Explain the difference between Clustered and Non-Clustered indexes.
 Clustered index: 1.The table rows are physically sorted based on the clustered index key
2.Only 1 clustered index per table (because data can be sorted in only one way).
3.By default, SQL Server creates a clustered index on a primary key.
4.Index size is smaller since it contains actual data rows.
5.Faster for range queries (BETWEEN, >, <) because rows are physically sorted.

Non-Clustered:1.The table rows are not sorted; the index contains pointers to the actual data.
2.Can have multiple non-clustered indexes per table
3.Often used for columns that are frequently searched but not primary key.
4.Index size can be larger because it stores pointers (row locators) in addition to key values.
5.Slightly slower than clustered index because it needs to follow pointers to the actual data.

--b. What are the disadvantages of using too many indexes?
   1. Slower Write Operations:* Every time you INSERT, UPDATE, or DELETE data, all affected indexes need to be updated.
More indexes = more overhead for write operations.
 2.Increased Storage Space: *Indexes take up disk space.
 *Too many indexes can significantly increase storage requirements, especially for large tables.
3.Maintenance Overhead:*Indexes need regular maintenance: rebuilding or reorganizing to avoid fragmentation.
*Too many indexes make maintenance tasks longer and more complex.
4.Query Optimizer Confusion:*SQL Server’s query optimizer might have too many options to choose from.
*This can sometimes lead to suboptimal execution plans, actually slowing queries down in certain cases.
5.Memory Usage: *Indexes use memory (buffer cache) when executing queries.
*Too many indexes can consume valuable memory, leaving less for actual query execution.

--17. What is a view in SQL Server, and why do we use it?
    A view is a virtual table in SQL Server. It does not store data physically like a table; instead, it stores a SELECT query.
    When you query a view, SQL Server runs the underlying query and returns the result.
    USE: 
  1.  Simplify Complex Queries:
Encapsulate joins, filters, and calculations into a single view for easier access.

2.Security / Access Control:
Restrict access to specific columns or rows.
Example: give users access to vw_EmployeeDetails but not the full Employees table.

3.Consistency & Reusability
Centralize logic in a view; if the logic changes, you only need to update the view.

4.Data Abstraction:
Hide the underlying table structure from users.

--c. What is the difference between a view and a table?
    Table: 1.Table Stores data physically
    2.Table Data Retrieve Direct access to rows and columns
    3.Table can Update Freely
    4.Table Access is controlled via table permissions
    5. Table can Created once, holds data permanently
    View: 1. view Does not store data physically
    2.Returns data based on the underlying SELECT query
    3.Updatable only if it meets certain rules (no joins, no aggregates, no DISTINCT)
    4.View permissions Can restrict access to certain rows/columns without giving table access
    5.Virtual, computed on-the-fly whenever queried

    Table: Real data storage.
View: Virtual table; simplifies queries, adds security, and abstracts complexity.

--d. What is the difference between a simple view and a complex view?
     Simple View: 1. Based on a single table
     2.It Used to hide specific columns/rows from a table
     3.It is Can usually be updated (INSERT, UPDATE, DELETE allowed) Follow sql rule
    *Complex View: 1.Based on multiple tables (joins) or includes functions, group by, aggregations
    2.Generally not updatable (unless certain conditions are met)
    3.It is Used to encapsulate complex queries and present combined or aggregated data

--e. What are the limitations of using views in SQL Server?
    1.Performance Issues:
Views don’t store data (except indexed views). Each time you query a view, SQL Server must run the underlying query.
2.Not Always Updatable:
If a view contains joins, DISTINCT, GROUP BY, aggregate functions, UNION, or computed columns, it usually cannot be updated.
3.Dependency Management:
Changes in the underlying tables (renaming/dropping columns) can break the view.
4.No Parameter Support:
Unlike stored procedures, views cannot accept parameters directly.
5.Indexing Limitations:
Only indexed views can persist data, but they come with restrictions (schema binding, deterministic functions,

--f. How does an indexed view differ from a regular view
   Regular View:Virtual (does not store data)
   It is Executes the SELECT query each time 
   Cannot have its own index
   Good for security, abstraction, and simplicity
*Indexed view: Stores data physically like a table (materialized)
   Faster retrieval because data is precomputed and stored
   Can have clustered and non-clustered indexes
   Good for performance when dealing with complex aggregations or joins
 
--18. What is sequence and synonyms in SQL?
    Sequence:A sequence is a user-defined object that generates a sequence of numeric values (similar to IDENTITY but more flexible).
Can be incremented, decremented, cached, or cycled.
Not tied to a specific table.
   synonyms:
   A synonym is an alias for another database object (table, view, stored procedure, function, etc.).
Helps simplify queries or reference objects across databases/servers.







