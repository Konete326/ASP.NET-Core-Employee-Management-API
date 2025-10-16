CREATE DATABASE EmployeeDB;
GO
USE EmployeeDB;
GO

CREATE TABLE Employees (
    EmpId INT IDENTITY(1,1) PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Designation VARCHAR(50),
    Department VARCHAR(50),
    Email VARCHAR(100),
    Salary DECIMAL(10, 2)
);
GO
INSERT INTO Employees (FullName, Designation, Department, Email, Salary) 
VALUES 
('John Doe', 'Software Engineer', 'IT', 'john.doe@example.com', 70000.00),
('Jane Smith', 'Product Manager', 'Product', 'jane.smith@example.com', 85000.00),
('Mike Johnson', 'HR Manager', 'Human Resources', 'mike.johnson@example.com', 60000.00);
GO
