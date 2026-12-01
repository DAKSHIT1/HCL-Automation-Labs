USE hcl_sql_assessment;

-- Q28: Create a view named HighSalaryEmployees for employees earning more than 50000
CREATE OR REPLACE VIEW HighSalaryEmployees AS
SELECT Employee_ID, Employee_Name, Department_ID, Salary, City
FROM Employee
WHERE Salary > 50000;

-- Q29: Retrieve records from the HighSalaryEmployees view
SELECT *
FROM HighSalaryEmployees;

-- Q30: Create an index on the City column
CREATE INDEX idx_employee_city
    ON Employee (City);

-- Q32: Create a table with PRIMARY KEY, NOT NULL, UNIQUE, CHECK and FOREIGN KEY constraints
CREATE TABLE IF NOT EXISTS Assessment_Employee_Demo (
                                                        Emp_ID INT PRIMARY KEY,
                                                        Emp_Code VARCHAR(20) NOT NULL UNIQUE,
    Emp_Name VARCHAR(100) NOT NULL,
    Dept_ID INT,
    Salary DECIMAL(10, 2) NOT NULL CHECK (Salary > 0),
    CONSTRAINT fk_demo_dept
    FOREIGN KEY (Dept_ID) REFERENCES Department(Department_ID)
    ON DELETE SET NULL
    );

-- Q33: Demonstrate ON DELETE CASCADE and ON DELETE SET NULL
DROP TABLE IF EXISTS Cascade_Task_Demo;
CREATE TABLE Cascade_Task_Demo (
                                   Task_ID INT PRIMARY KEY,
                                   Department_ID INT,
                                   Task_Title VARCHAR(100) NOT NULL,
                                   CONSTRAINT fk_cascade_dept
                                       FOREIGN KEY (Department_ID) REFERENCES Department(Department_ID)
                                           ON DELETE CASCADE
);

-- Q34: Attempt inserting an employee with a non-existent Department_ID (expected to fail due to FK)
-- INSERT INTO Employee (Employee_ID, Employee_Name, Department_ID, Salary, City)
-- VALUES (99, 'InvalidDeptEmp', 999, 45000, 'Vijayawada');