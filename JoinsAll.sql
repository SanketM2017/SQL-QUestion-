

use ADE_AUG_2025


CREATE TABLE Departments (
    DeptId INT PRIMARY KEY,
    DeptName VARCHAR(50)
);



INSERT INTO Departments (DeptId, DeptName) VALUES
(10, 'Administration'),
(20, 'Finance'),
(30, 'Sales'),
(40, 'Marketing'),
(50, 'HR'),
(60, 'Operations'),
(70, 'IT'),
(90, 'Logistics'),
(110, 'Management');


--Joins
---Type of Joins
/*
1	Equi Join		
	1	INNER JON	
	2	OUTER JOIN	
		1	LEFT OUTER JOIN 
		2	RIGHT OUTER JOIN 
		3	FULL OUTER JOIN 
	3	CROSS JOIN	
	4	SELF JOIN	
			
2	Non Equi Join		

*/

--- Equi Join	
-- 1	INNER JON
		-- Inner join will return matching recrods from both tables

Select * from [dbo].[DEPT_INFO]
Select * from  [dbo].[EMP_INFO]

Select EMP_ID,DEPARTMENT_ID,FIRST_NAME, LAST_NAME,SALARY,DEPARTMENT_ID,DEPT_NAME,MGR_ID from EMP_INFO EMP INNER JOIN [DEPT_INFO] dept ON  (EMP.DEPT_ID=DEPT.DEPARTMENT_ID)







-- 1	LEFT OUTER JON
	-- Left Outer join will return matching recrods from both tables and non- matching records from LEFT table.

	
-- 1	RIGHT OUTER JON
		-- RIGHT Outer join will return matching recrods from both tables and non- matching records from RIGHT table.

		
-- 1	FULL OUTER JON
-- FULL Outer join will return matching recrods from both tables and non- matching records from BOTH table.