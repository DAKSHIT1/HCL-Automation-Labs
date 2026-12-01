CREATE DATABASE IF NOT EXISTS hcl_sql_assessment;
USE hcl_sql_assessment;

DROP TABLE IF EXISTS Project;
DROP TABLE IF EXISTS Employee;
DROP TABLE IF EXISTS Department;

-- 1. Department Table
CREATE TABLE Department (
                            Department_ID INT PRIMARY KEY,
                            Department_Name VARCHAR(50) NOT NULL UNIQUE
);

-- 2. Employee Table
CREATE TABLE Employee (
                          Employee_ID INT PRIMARY KEY,
                          Employee_Name VARCHAR(100) NOT NULL,
                          Department_ID INT NULL,
                          Salary DECIMAL(10, 2) CHECK (Salary > 0),
                          City VARCHAR(50),
                          CONSTRAINT fk_emp_dept
                              FOREIGN KEY (Department_ID) REFERENCES Department(Department_ID)
                                  ON DELETE SET NULL
);

-- 3. Project Table
CREATE TABLE Project (
                         Project_ID INT PRIMARY KEY,
                         Project_Name VARCHAR(100) NOT NULL,
                         Department_ID INT,
                         Budget DECIMAL(12, 2) CHECK (Budget > 0),
                         CONSTRAINT fk_proj_dept
                             FOREIGN KEY (Department_ID) REFERENCES Department(Department_ID)
                                 ON DELETE CASCADE
);