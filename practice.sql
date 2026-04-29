CREATE DATABASE PracticeDB;

USE PracticeDB;

CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100)
);

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Salary DECIMAL(10, 2),
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

INSERT INTO Departments (DepartmentID, DepartmentName) VALUES (1, 'Human Resources');
INSERT INTO Departments (DepartmentID, DepartmentName) VALUES (2, 'Engineering');
INSERT INTO Departments (DepartmentID, DepartmentName) VALUES (3, 'Marketing');

INSERT INTO Employees (EmployeeID, FirstName, LastName, Salary, DepartmentID) VALUES (101, 'John', 'Doe', 60000.00, 1);
INSERT INTO Employees (EmployeeID, FirstName, LastName, Salary, DepartmentID) VALUES (102, 'Jane', 'Smith', 85000.00, 2);
INSERT INTO Employees (EmployeeID, FirstName, LastName, Salary, DepartmentID) VALUES (103, 'Mike', 'Johnson', 75000.00, 2);
INSERT INTO Employees (EmployeeID, FirstName, LastName, Salary, DepartmentID) VALUES (104, 'Emily', 'Davis', 55000.00, 3);

UPDATE Employees SET Salary = 90000.00 WHERE EmployeeID = 102;

DELETE FROM Employees WHERE EmployeeID = 104;

SELECT Employees.FirstName, Employees.LastName, Departments.DepartmentName 
FROM Employees 
INNER JOIN Departments ON Employees.DepartmentID = Departments.DepartmentID;

SELECT Departments.DepartmentName, Employees.FirstName, Employees.LastName 
FROM Departments 
LEFT JOIN Employees ON Departments.DepartmentID = Employees.DepartmentID;

SELECT Employees.FirstName, Employees.LastName, Departments.DepartmentName 
FROM Employees 
RIGHT JOIN Departments ON Employees.DepartmentID = Departments.DepartmentID;

CREATE VIEW HighEarners AS 
SELECT FirstName, LastName, Salary 
FROM Employees 
WHERE Salary > 70000.00;

SELECT * FROM HighEarners;
