


Select * from EmployeeDetail


100 Series sql Question:


--1.How to the retrieve the second highest salary of an employee
Select MAX(Salary) from EmployeeDetail Where Salary<(Select MAX(Salary) from EmployeeDetail)

--2.How to get nth highest salary
	select * from (select * , dense_rank() over(order by salary desc)as rn  from EmployeeDetail ) 
	as aa where rn=2

	select Top 1  * from EmployeeDetail where Salary < 
	(select MAX(salary) from EmployeeDetail) order by Salary desc

	
	select Top 1 salary  from EmployeeDetail where Salary < 
	(select Top 1 salary  from EmployeeDetail order by Salary desc) order by Salary desc

	select * from EmployeeDetail where Salary in(select Top 1 salary  from EmployeeDetail where Salary < 
	(select Top 1 salary  from EmployeeDetail order by Salary desc) order by Salary desc)


--3..Write the Query to display the Current date and time in
	select GETDATE()
	select cast(GETDATE() as date)
	select FORMAT(getdate(),'dd-MM-yyyy')

--4.How do you fetch all employee whose salary is greater than the averge salary
select * from EmployeeDetail where salary >(select AVG(salary) from EmployeeDetail)

--5.How do you fetch all employee whose salary is lower than the averge salary
select * from EmployeeDetail where salary <(select AVG(salary) from EmployeeDetail)

-- 6.How to find duplicate record in the tabl
 
select FirstName ,COUNT(*) FROM EmployeeDataa GROUP BY FirstName having COUNT(*)>1

 SELECT *
FROM EmployeeDataa
WHERE FirstName IN (
    SELECT FirstName
    FROM EmployeeDataa
    GROUP BY FirstName
    HAVING COUNT(*) > 1
)

select * FROM EmployeeDataa GROUP BY FirstName having COUNT(*)>1

select FirstName,count(*) as duplicaterow from employee group by FirstName having count(*)>1

--6.How can you delete duplicate record ROW in
	With CTE AS
	(Select firstName,
	ROW_NUMBER() OVER(PARTITION BY FirstName Order by FirstName) As Row_num from EmployeeDetail)
	Delete from CTE Where Row_num>1

--7.How to common record in the two table
	Select * from Firsttable 
	  intersect
	  Select * from Secondtable
--8.How to retrieve the last 10 record from a table
	Select * from EmployeeDataa  order by EmployeeID desc LIMIT 10;

  --9.How do you fetch the top 5 employees with the highest salaries
	Select * from  EmployeeDataa  order by  Salary desc LIMIT 5;
	
  --10.How to calculate the total salary of all employees
	Select SUM(Salary) As total from Employee_Details 
	
  --11.How to write a query to find all employees who joined in the year 2020
	Select * from EmployeeDetail Where YEAR(join_date) = 2020
  --12.Write a query to find employee whose name start with 'A'
  Select * from EmployeeDetail Where FirstName LIKE 'A%'

  --13.How can you find the employees who do not have a manager
	Select * from EmployeeData Where ManagerID IS Null

 --   14.How to find the department with the highest number of employees
	select DepartmentID, COUNT(*) from Department  group by DepartmentID order by Count(*) desc 

	--15.How to get the count of employees in each department
		Select DepartmentID, COUNT(*) from Department Group by DepartmentID

	--16.write the query to fetch employees having the higest salary in each department

	--17.How to get Count the employees each department
		Select EmployeeID,COUNT(*) from EmployeeDetail group by EmployeeID;

	--18.How to fetch employees having the highest salary in each  department

	--19.How to update the salary of all employee by 10%
		Update Employee set Salary = Salary*1.1;

	--20.How can you find employees whose salary is between 50,000 and 1,00,000
	Select * from Employee_Details Where Salary between 50000 and 100000

	--19.How to find the youngest employee in the organization?
	 Select * from EmployeeDetail order by birthdate desc Limit 1;

	 --20.How to fetch the first and last record from a table?
	 
	 --21.Write a query to find all employees who report to a specific manager. 

	 --22.How can you find the total number of departments in the company? 
	 --23.How to find the department with the lowest average salary?
	 --24.How to delete all employees from a department in one query?
	 --25.How to display all employees who have been in the company for more than 5 years? 
	 --26.How to find the second-largest value from a table? 
	 --27.How to write a query to remove all records from a table but keep the table structure? 
	 --28.Write a query to get all employee records in XML format. 
	 --29.How to get the current month’s name from? 
	 --30.How to convert a string to lowercase in?
	 --31.How to find all employees who do not have any subordinates? 
	 --32.Write a query to calculate the total sales per customer in a sales table
	 --33.How to write a query to check if a table is empty? 
	 --34.How to find the second highest salary for each department? 
	 --35.Write a query to fetch employees whose salary is a multiple of 10,000. 
	 Select * from EmployeeDetail Where Salary % 10000 = 0
	 --36.How to fetch records where a column has null values? 
	 --37.How to write a query to find the total number of employees in each job title? 
	 --38.Write a query to fetch all employees whose names end with ‘n’.
	 --39.How to find all employees who work in both departments 101 and 102? 
	 --40.Write a query to fetch the details of employees with the same salary. 
	 --41.How to update salaries of employees based on their department? 
	 --42.How to write a query to list all employees without a department? 
	 --43.Write a query to find the maximum salary and minimum salary in each department. 
	 --44.How to list all employees hired in the last 6 months? 
	 --45.Write a query to display department-wise total and average salary.
	 --46.How to find employees who joined the company in the same month and year as their manager? 
	 --47.Write a query to count the number of employees whose names start and end with the same letter.
	 --48.How to retrieve employee names and salaries in a single string? 
	 --49.How to find employees whose salary is higher than their manager's salary? 
	 --50.Write a query to get employees who belong to departments with less than 3 employees.
	 --51.How to write a query to find employees with the same first name?
	 --52.How to write a query to delete employees who have been in the company for more than 15 years?
	 --53.Write a query to list all employees working under the same manager.
	 --54.How to find the top 3 highest-paid employees in each department?