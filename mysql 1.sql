-- Question 1 : Explain the fundamental differences between DDL, DML, and DQL
-- commands in SQL. Provide one example for each type of command.
-- Answer1: Fundamental Differences Between DDL, DML, and DQL Commands in SQL
-- 1. DDL – Data Definition Language
-- Purpose
-- DDL commands are used to define, create, alter, or delete the structure of database objects such as tables, views, indexes, schemas, etc.
-- Key Characteristics
-- Works on schema/structure, not on actual data.
-- Automatically commits changes (cannot be rolled back in many systems).
-- Used by DBAs or developers while designing or modifying a database.
-- Common Commands
-- CREATE, ALTER, DROP, TRUNCATE, RENAME
-- Example (DDL)
-- CREATE TABLE Students (
--     StudentID INT PRIMARY KEY,
--     Name VARCHAR(50),
--     Age INT
-- );

-- 2. DML – Data Manipulation Language
-- Purpose
-- DML commands are used to manipulate or modify data stored in tables.
-- Key Characteristics
-- Works on actual data.
-- Operations can be rolled back using transactions (COMMIT, ROLLBACK).
-- Used to add, update, or delete records.
-- Common Commands
-- INSERT, UPDATE, DELETE
-- Example (DML)
-- INSERT INTO Students (StudentID, Name, Age)
-- VALUES (1, 'Aarav', 20);

-- 3. DQL – Data Query Language
-- Purpose
-- DQL commands are used to query and retrieve data from the database.
-- Key Characteristics
-- Extracts information without modifying data.
-- Primarily used for searching and filtering records.
-- Common Command
-- SELECT
-- Example (DQL)
-- SELECT Name, Age 
-- FROM Students 
-- WHERE Age > 18;

-- Question 2 : What is the purpose of SQL constraints? Name and describe three common types
-- of constraints, providing a simple scenario where each would be useful.

-- Answer2: Purpose of SQL Constraints
-- SQL constraints are rules applied to table columns to ensure that the data entered into a database is accurate, valid, consistent, and reliable.
-- They help enforce data integrity by preventing invalid or contradictory data from being stored.
-- Three Common Types of SQL Constraints
-- 1. PRIMARY KEY Constraint
-- Description
-- Uniquely identifies each row in a table.
-- A primary key value cannot be NULL and cannot be duplicated.
-- Simple Scenario
-- In a Student table, each student must have a unique StudentID.
-- No two students can share the same ID, and the ID cannot be empty.
-- Example
-- CREATE TABLE Students (
--     StudentID INT PRIMARY KEY,
--     Name VARCHAR(50)
-- );

-- 2. FOREIGN KEY Constraint
-- Description
-- Establishes a relationship between two tables.
-- Ensures that a value in one table must exist in another table.
-- Simple Scenario
-- An Orders table stores CustomerID values, but each CustomerID must exist in the Customers table.
-- This prevents orders from being placed by non-existing customers.
-- Example
-- CREATE TABLE Orders (
--     OrderID INT PRIMARY KEY,
--     CustomerID INT,
--     FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
-- );

-- 3. CHECK Constraint
-- Description
-- Ensures that values in a column satisfy a specific condition.
-- Prevents invalid data from being inserted.
-- Simple Scenario
-- In an Employees table, the Age must be at least 18.
-- This prevents storing employees who are underage.
-- Example
-- CREATE TABLE Employees (
--     EmpID INT PRIMARY KEY,
--     Age INT CHECK (Age >= 18)
-- );

-- Question 3 : Explain the difference between LIMIT and OFFSET clauses in SQL. How
-- would you use them together to retrieve the third page of results, assuming each page
-- has 10 records?

-- Answer3: Difference Between LIMIT and OFFSET in SQL
-- 1. LIMIT
-- The LIMIT clause specifies how many rows to return from the result.
-- It restricts the number of records shown.
-- Example
-- SELECT * FROM Students
-- LIMIT 10;
-- This returns only the first 10 rows.
-- 2. OFFSET
-- The OFFSET clause tells SQL how many rows to skip before starting to return results.
-- Used for pagination.
-- Example
-- SELECT * FROM Students
-- OFFSET 20;

-- This skips the first 20 rows and then returns the rest.
-- Using LIMIT and OFFSET Together (Pagination)
-- To get a specific page of results, we use:
-- OFFSET = (page_number - 1) * page_size
-- LIMIT = page_size
-- Retrieve the Third Page (10 records per page)
-- Page size = 10
-- Page number = 3
-- Calculate Offset
-- OFFSET = (3 − 1) × 10  
-- OFFSET = 20
-- Final SQL Query
-- SELECT * FROM table_name
-- LIMIT 10
-- OFFSET 20;

INSERT INTO Categories (CategoryID, CategoryName)
VALUES
(1, 'Electronics'),
(2, 'Books'),
(3, 'Home Goods');
