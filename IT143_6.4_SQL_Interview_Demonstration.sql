/*
    IT143 Assignment 6.4 - SQL Interview Demonstration #5
    Purpose: Demonstrate SQL keys and common JOIN types.
    Self-contained SQL Server practice script using temporary tables.
*/
USE tempdb;
GO

DROP TABLE IF EXISTS #EmployeeSkills;
DROP TABLE IF EXISTS #Employees;
DROP TABLE IF EXISTS #Departments;
GO

/* DeptID is a primary key; DeptName is an alternate candidate key. */
CREATE TABLE #Departments
(
    DeptID INT NOT NULL PRIMARY KEY,
    DeptName VARCHAR(50) NOT NULL UNIQUE
);
GO

/* EmployeeID is the primary key; Email is unique.
   DeptID references Departments; ManagerID is a self-reference. */
CREATE TABLE #Employees
(
    EmployeeID INT NOT NULL PRIMARY KEY,
    EmployeeName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    DeptID INT NULL,
    ManagerID INT NULL,
    CONSTRAINT FK_Employees_Departments
        FOREIGN KEY (DeptID) REFERENCES #Departments(DeptID),
    CONSTRAINT FK_Employees_Manager
        FOREIGN KEY (ManagerID) REFERENCES #Employees(EmployeeID)
);
GO

/* EmployeeID + SkillName form a composite primary key. */
CREATE TABLE #EmployeeSkills
(
    EmployeeID INT NOT NULL,
    SkillName VARCHAR(50) NOT NULL,
    CONSTRAINT PK_EmployeeSkills PRIMARY KEY (EmployeeID, SkillName),
    CONSTRAINT FK_EmployeeSkills_Employees
        FOREIGN KEY (EmployeeID) REFERENCES #Employees(EmployeeID)
);
GO

INSERT INTO #Departments (DeptID, DeptName)
VALUES (10, 'Information Technology'),
       (20, 'Human Resources'),
       (30, 'Finance'),
       (40, 'Marketing');
GO

INSERT INTO #Employees
    (EmployeeID, EmployeeName, Email, DeptID, ManagerID)
VALUES (1, 'Ada Okafor', 'ada@example.com', 10, NULL),
       (2, 'Ben James', 'ben@example.com', 10, 1),
       (3, 'Chika Bello', 'chika@example.com', 20, 1),
       (4, 'David Cole', 'david@example.com', NULL, 1);
GO

INSERT INTO #EmployeeSkills (EmployeeID, SkillName)
VALUES (1, 'SQL'), (1, 'PowerShell'), (2, 'SQL'), (3, 'Excel');
GO

/* INNER JOIN: only rows with matching departments. */
SELECT e.EmployeeName, d.DeptName
FROM #Employees AS e
INNER JOIN #Departments AS d ON e.DeptID = d.DeptID;
GO

/* LEFT JOIN: all employees, including those without a department. */
SELECT e.EmployeeName, d.DeptName
FROM #Employees AS e
LEFT JOIN #Departments AS d ON e.DeptID = d.DeptID;
GO

/* RIGHT JOIN: all departments, including those without employees. */
SELECT e.EmployeeName, d.DeptName
FROM #Employees AS e
RIGHT JOIN #Departments AS d ON e.DeptID = d.DeptID;
GO

/* FULL OUTER JOIN: matched rows and unmatched rows from both tables. */
SELECT e.EmployeeName, d.DeptName
FROM #Employees AS e
FULL OUTER JOIN #Departments AS d ON e.DeptID = d.DeptID;
GO

/* CROSS JOIN: every possible employee-department combination. */
SELECT e.EmployeeName, d.DeptName
FROM #Employees AS e
CROSS JOIN #Departments AS d;
GO

/* SELF JOIN: match each employee to their manager in the same table. */
SELECT
    employee.EmployeeName AS Employee,
    manager.EmployeeName AS Manager
FROM #Employees AS employee
LEFT JOIN #Employees AS manager
    ON employee.ManagerID = manager.EmployeeID;
GO

/* Additional example: employees and their skills. */
SELECT e.EmployeeName, s.SkillName
FROM #Employees AS e
INNER JOIN #EmployeeSkills AS s
    ON e.EmployeeID = s.EmployeeID;
GO
