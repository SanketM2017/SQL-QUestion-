


Select * from [dbo].[RetailInvoiceDetail] 


--Q.1.A. Retrieve the top 3 highest invoice transactions based on total amount (Quantity × UnitPrice).
select Top 3 *, (Quantity * UnitPrice) As TotalAmount from [dbo].[RetailInvoiceDetail] 
  order by TotalAmount desc 

--  Q.1.B. Write a T-SQL query to return all invoice records along with a new column
--OrderType, which should display 'Bulk Order' if the quantity is 5 or more,
--and 'Normal Order' otherwise.

Select *,case When Quantity>=25 Then 'Bulk order' 
else 'Normal Order'
End as OrderType from [RetailInvoiceDetail]

--Q.1.C. Write a T-SQL query to return all invoice records along with a new column
--DeliveryDeadline, which is calculated by adding the respective number of
--delivery days to the InvoiceDate for each country.
--● 'United Kingdom' 7 Days
--● 'Germany' 10 Days
--● 'India' 15 Days
--● 'France' 6 Days
--● 'United States' 10 Days

Select *, DateAdd(Day,CASE Country
	When 'United Kingdom' THEN 7 
	When 'Germany' THEN 10 
	When 'India' THEN 15 
	When 'France' THEN 6 
	when 'United States' THEN 10 
	ELSE 0
	END, InvoiceDate) As DeliveryDeadline
	From [RetailInvoiceDetail]

--	1.d. Find customers who have purchased the same product in more than one
--country.
   SELECT CustomerID,Description
FROM [dbo].[RetailInvoiceDetail] 
GROUP BY CustomerID,Description
HAVING COUNT(DISTINCT Country) > 1; 

Select * from [RetailInvoiceDetail]

--Q.1.e. Retrieve all products purchased in France or India that do not belong to
--the 'Lighting' or 'Gadgets' categories.
SELECT Description, Category, Country
From RetailInvoiceDetail
WHERE Country IN ('France', 'India')
  AND Category NOT IN ('Lighting', 'Gadgets');

  Select * from RetailInvoiceDetail

-- Q.1.F. Calculate the total monthly sales revenue, where revenue is calculated as
--Quantity × UnitPrice for each transaction for the current year.

SELECT YEAR(InvoiceDate) AS Year, MONTH(InvoiceDate) AS Month, 
       SUM(Quantity * UnitPrice) AS TotalRevenue
FROM RetailInvoiceDetail
WHERE YEAR(InvoiceDate) = YEAR(GETDATE())
GROUP BY YEAR(InvoiceDate), MONTH(InvoiceDate)
ORDER BY Year, Month;


--Q.1.g. Calculate the total sales revenue for each country, where revenue is
--computed as Quantity × UnitPrice for every transaction. Do not consider
--the null values for the country column
		Select Country,Sum(Quantity * UnitPrice) As TotalReveune
		from RetailInvoiceDetail
		Where Country IS Not NUll
		Group by Country

--h. Write a T-SQL query to calculate the total sales revenue (Quantity ×
--UnitPrice) and number of invoices for each country and sales channel.
--Only include those records where the total revenue exceeds 5,000.

Select Country, SalesChannel,
	Sum(Quantity * UnitPrice) As TotalReveune,
	Count(InvoiceNo) As InvoiceCount
	from [RetailInvoiceDetail]
	Group by Country, SalesChannel
	Having Sum(Quantity * UnitPrice) >5000
	
--i. Increase UnitPrice by 10% for all 'Lighting' category products sold in India
--as part of a seasonal price update. Update the column value.
		Update [RetailInvoiceDetail] 
		set UnitPrice = UnitPrice * 1.10
		Where Category = 'Lighting' AND Country = 'India'

--j. Remove all records from the RetailInvoiceDetails table where any of the
--columns contain a NULL value.

DELETE FROM [RetailInvoiceDetail]
WHERE InvoiceNo IS NULL
	OR Description IS NULL
   OR Quantity IS NULL
   OR UnitPrice IS NULL
   OR InvoiceDate IS NULL
   OR Country IS NULL
   OR Category IS NULL
   OR SalesChannel IS NULL
   OR PaymentMethod IS NULL
   OR CustomerID IS NULL;


   Select * from [RetailInvoiceDetail]  

   --Question 2
    /* Differentiate Between Primary Key and Unique Constraint in SQL with
Examples

Primary Key: Only One Primary key in the table 
Primary  key Cannot have Null Values.
Primary key automatically CLustered Index create


Unique Key: Multiple Unique Constraints in the table 
Column under a Unique Constraints can have NULL Values
Unique key Created then Non Clustered Create

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    Name NVARCHAR(100),
    Email NVARCHAR(100)
);


Unique key :
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    Name NVARCHAR(100),
    Email NVARCHAR(100) UNIQUE
);


.*/





--   c. Create a table named Employee with the following condition on the
--BasicSalary column:
--● It must not be NULL
--● It must be between 10,000 and 2,00,000
--● If no salary is provided, it should default to 25,000
--Write the CREATE TABLE query to implement these constraints
	Create table Employee(
	EmployeeID int primary key,
	Name Varchar(200),
	BasicSalary Decimal(10,2) Not NULl DEFAULT 25000 Check(BasicSalary Between 10000 AND 200000)
	)
--d. You are designing a simple database for a company to manage its
--departments and employees. Each employee belongs to a department.
--● Create a Departments table with DepartmentID as the primary key.
--● Create an Employees table where DepartmentID is a foreign key
--referencing the Departments table.
--● Apply the ON DELETE CASCADE option so that if a department is
--deleted, all its related employees are also automatically deleted.

	CREATE TABLE Department (
    DepartmentID INT PRIMARY KEY,
    DepartmentName NVARCHAR(100)
);

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    Name NVARCHAR(100),
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID) ON DELETE CASCADE
);


--3. Import BankTranctionDetails.csv as BankTranctionDetails Table. Write T-SQL code
--to get below answers.
--a. Write a T-SQL query to get the following details for all "Salary Credit"
--transactions:
--● Transaction_ID, Date, Transaction_Type, Description
--● Day of the week on which the transaction occurred
--● Number of days since the transaction date till today


        select * from [dbo].[Banktransitiondetail]

        SELECT 
    Transaction_ID,[Date], Transaction_Type, Description,
    DATENAME(WEEKDAY, [Date]) AS WeekDay,
    DATEDIFF(DAY, [Date], GETDATE()) AS DaysSinceTransaction
FROM 
    [Banktransitiondetail] 
WHERE 
    Description = 'Salary Credit'
    Order by Transaction_ID desc ;


--b. Write a T-SQL query to display the Year, Month, Total Credit Amount, Total
--Debit Amount, and Transaction Count for each month and year.
--● Note: Debit amounts are stored as negative values; consider their
--absolute value for aggregation.
	



	SELECT 
    YEAR([Date]) AS TxnYear,
    MONTH([Date]) AS TxnMonth,
    SUM(CASE WHEN Amount > 0 THEN Amount ELSE 0 END) AS TotalCredit,
    SUM(CASE WHEN Amount < 0 THEN ABS(Amount) ELSE 0 END) AS TotalDebit,
    COUNT(Transaction_ID) AS TransactionCount
FROM Banktransitiondetail
GROUP BY YEAR([Date]), MONTH([Date])
ORDER BY TxnYear, TxnMonth;



--4. Import SalesmanTarget.csv and SalesmanSale.csv as SalesmanTarget and
--SalesmanSale Table. Write T-SQL code to Calculate Remaining Sales Targets for
--Salesmen.

SELECT 
    t.Name,
    t.Target AS TotalTarget,
    ISNULL(SUM(s.Sale), 0) AS TotalSale,
    t.Target - ISNULL(SUM(s.Sale), 0) AS RemainingTarget
FROM 
    SalesmanTarget t
LEFT JOIN 
    SalesmanSale s ON t.Name = s.Name
GROUP BY 
    t.Name, t.Target
ORDER BY 
    t.Name;


  Select * from [dbo].[SalesmanTarget]
   Select * from [dbo].[SalesmanSale]

--5. Write a T-SQL query to calculate:
--a. The total sum of all positive values as Sum_Pos_Values.
 --b. The total sum of all negative values as Sum_Neg_Values.
	CREATE TABLE ValuesTable (
    POS_Neg_Values INT
);

INSERT INTO ValuesTable (POS_Neg_Values) VALUES
(-5), (-3), (2), (7), (-10), (8), (12), (-3);


		SELECT 
    SUM(CASE WHEN POS_Neg_Values > 0 THEN POS_Neg_Values ELSE 0 END) AS Sum_Pos_Values,
    SUM(CASE WHEN POS_Neg_Values < 0 THEN POS_Neg_Values ELSE 0 END) AS Sum_Neg_Values
FROM ValuesTable;  

--   1.B. Can we define more than one column as a Primary Key individually in a
--single table? If not, how can we make sure multiple columns are both
--unique and not null? Create an Example.

	No. A table can have only one Primary Key,
	but that primary key can consist of multiple columns (called a composite key)

select * from [dbo].[SalesmanTarget]
Select * from [dbo].[SalesmanSale]


--6. Import CustomerInfoNew.csv and CustomerInfoOld.csv as CustomerInfoNew and
--CustomerInfoOld Table.
--Write a query to compare both sources and classify each record as:
--a. 'UPDATE' – if the customer exists in both sources with the same city
--b. 'INSERT' – if the customer is only in CustomerInfoNew
--c. 'DELETE' – if the customer is only in CustomerInfoOld
--d. Note: Use Full Outer Join
	SELECT 
    COALESCE(n.CUST_ID, o.CUST_ID) AS CUST_ID,
    COALESCE(n.CUST_CITY, o.CUST_CITY) AS CUST_CITY,
    CASE
        WHEN n.CUST_ID IS NOT NULL AND o.CUST_ID IS NOT NULL AND n.CUST_CITY = o.CUST_CITY THEN 'UPDATE'
        WHEN n.CUST_ID IS NOT NULL AND o.CUST_ID IS NULL THEN 'INSERT'
        WHEN n.CUST_ID IS NULL AND o.CUST_ID IS NOT NULL THEN 'DELETE'
    END AS ROW_TYPE
FROM [CustomerNewInfo] n
Full outer join CustomerInfoOld o
    ON n.CUST_ID = o.CUST_ID;


   
	Select * from CustomerInfoOld
  Select * from [CustomerNewInfo]

--7. Import EmployeeData.csv and DepartmentData.csv as EmployeeData and
--DepartmentData table.
--Write T-SQL query to fetch DepartmentName and Number of employees working
--in each department.
		

SELECT DeptName, COUNT(e.EmployeeID) AS EmployeeCount
FROM [dbo].[DeptInfo] d
left Join EmployeeData e ON d.DeptId = e.DeptId
GROUP BY d.DeptName
order by DeptName, EmployeeCount desc ;


Select * from [dbo].DepartmentData
Select * from EmployeeData

--8. Write a T-SQL query using the MERGE statement to perform insert and update
--operations based on matching records between two tables
		
	MERGE INTO SalesmanTarget AS target
USING (
    SELECT Name, SUM(Sale) AS TotalSales
    FROM SalesmanSale
    GROUP BY Name
) AS source
ON target.Name = source.Name
WHEN MATCHED THEN
    UPDATE SET target.Target = target.Target + source.TotalSales
WHEN NOT MATCHED BY TARGET THEN
    INSERT (Name, Target)
    VALUES (source.Name, source.TotalSales);



	Select * from [SalesmanSale]
	Select * from [SalesmanTarget]

--9. Import EmployeeSalary.csv as EmployeeSalary table and Write a T-SQL
--query to display all employee records in ascending order by Id and append a
--final row showing the total salary paid to all employees.
	Select * from [dbo].[EmployeeSalary] order by id Asc


SELECT ID, Name, Salary
FROM EmployeeSalary 
UNION ALL
SELECT NULL AS ID, 'Total' AS Name, SUM(Salary) AS Salary
FROM EmployeeSalary
ORDER BY ID, Salary desc ;         


       

--10. Import FacultyAssignments.csv file as FacultyAssignments table and Write
--a T-SQL query to return one row per department, with all faculty names
--concatenated as a comma-separated list.
	SELECT Dept_id,
       STRING_AGG(Faculty_Name, ', ') AS FacultyList
FROM [dbo].[FacultyAssisgment]
GROUP BY Dept_id;

Select * from [FacultyAssisgment]

--11.Import CustomerGenInfo.csv and Write a T-SQL query to update all gender
--values in the CustomerInfo table by flipping 'M' to 'F' and 'F' to 'M'.

     select * from CustomerGenInfo 


             UPDATE CustomerGenInfo
SET 
    CustomerNam = CASE CustomerID
        WHEN 101 THEN 'Rahul'
        WHEN 102 THEN 'Priya'
        WHEN 103 THEN 'Karan'
        WHEN 104 THEN 'Meena'
        WHEN 105 THEN 'Anjali'
        WHEN 106 THEN 'Ramesh'
    END,
    Gender = CASE CustomerID
        WHEN 101 THEN 'M'
        WHEN 102 THEN 'F'
        WHEN 103 THEN 'M'
        WHEN 104 THEN 'F'
        WHEN 105 THEN 'F'
        WHEN 106 THEN 'M'
    END
WHERE CustomerID IN (101, 102, 103, 104, 105, 106);
