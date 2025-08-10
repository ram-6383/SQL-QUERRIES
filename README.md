Internship Task – Database Schema & Data Insertion
📌 Overview
This project is part of my internship work, where I created a database schema and inserted multiple records into various tables.
The database is designed to store and manage structured information effectively using MySQL.

📂 Project Structure
Schema Creation – Defines the database and its tables.

Data Insertion – Inserts multiple values into each table.

Relationships – Tables are linked with appropriate primary and foreign keys.

🗄️ Database Schema
CREATE DATABASE InternshipDB;

USE InternshipDB;

-- Example Table 1
CREATE TABLE Department (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50),
    Location VARCHAR(50)
);

-- Example Table 2
CREATE TABLE Employee (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    DeptID INT,
    Salary DECIMAL(10,2),
    FOREIGN KEY (DeptID) REFERENCES Department(DeptID)
);
📥 Data Insertion Example

INSERT INTO Department (DeptID, DeptName, Location)
VALUES
(1, 'HR', 'Chennai'),
(2, 'IT', 'Bangalore'),
(3, 'Finance', 'Mumbai');

INSERT INTO Employee (EmpID, EmpName, DeptID, Salary)
VALUES
(101, 'John Doe', 1, 45000),
(102, 'Jane Smith', 2, 60000),
(103, 'Mark Lee', 3, 50000);
⚙️ Requirements
MySQL or compatible RDBMS

SQL script execution tool (MySQL CLI, Workbench, or phpMyAdmin)

🚀 How to Run
Open MySQL or your preferred SQL environment.

Copy and execute the schema creation script.

Run the data insertion script.

Use SELECT * FROM table_name; to verify data.

📈 Output
Database with multiple linked tables.

Each table contains multiple records.

Supports data retrieval and joins between tables.