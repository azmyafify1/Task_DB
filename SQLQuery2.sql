CREATE DATABASE Task_1
GO
USE Task_1
go
--1.Create a table named "Employees" with columns for ID (integer), Name (varchar), and Salary (decimal).
CREATE TABLE Employees (
  ID integer ,
  name varchar(30), 
  Salary decimal
)
--2.Add a new column named "Department" to the "Employees" table with data type varchar(50).
ALTER TABLE Employees
ADD Department varchar(50)

--3.Remove the "Salary" column from the "Employees" table.

ALTER TABLE Employees
drop COLUMN Salary 

--4.Rename the "Department" column in the "Employees" table to "DeptName".
EXEC sp_rename 'Employees.Department', 'DeptName', 'COLUMN';

--5.Create a new table called "Projects" with columns for ProjectID (integer) and ProjectName (varchar).
CREATE TABLE Projects (
ProjectID INT,
ProjectName varchar (50)
)
--6.Add a primary key constraint to the "Employees" table for the "ID" column.

ALTER TABLE Employees
ALTER COLUMN ID integer NOT NULL;
ALTER TABLE Employees
ADD CONSTRAINT PK_Employees PRIMARY KEY (ID);

--7.Add a unique constraint to the "Name" column in the "Employees" table.
ALTER TABLE Employees
ADD CONSTRAINT UQ_Employees_Name UNIQUE (Name);

--8.Create a table named "Customers" with columns for CustomerID (integer), FirstName (varchar), LastName (varchar), and Email (varchar), and Status (varchar).
CREATE TABLE Customers (
CustomerID int,
FirstName varchar (50),
LastName varchar (50),
Email varchar (50),
Status varchar (50)
)
--9.Add a unique constraint to the combination of "FirstName" and "LastName" columns in the "Customers" table.
ALTER TABLE Customers
ADD CONSTRAINT UQ_Customers_FullName UNIQUE (FirstName, LastName);

--10.Create a table named "Orders" with columns for OrderID (integer), CustomerID (integer), OrderDate (datetime), and TotalAmount (decimal).
CREATE TABLE Orders (
OrderID INT ,
CustomerID INT ,
OrderDate datetime,
TotalAmount decimal
)
--11.Add a check constraint to the "TotalAmount" column in the "Orders" table to ensure that it is greater than zero.
ALTER TABLE Orders
ADD CONSTRAINT CHK_TotalAmount CHECK (TotalAmount > 0);

--12.Create a schema named "Sales" and move the "Orders" table into this schema.

CREATE SCHEMA Sales
GO

ALTER SCHEMA Sales TRANSFER dbo.Orders;
GO

--13.Rename the "Orders" table to "SalesOrders."
EXEC sp_rename 'Sales.Orders', 'SalesOrders'
