USE hcl_sql_assessment;

-- Q8: Create Employee table (reference / standalone check)
CREATE TABLE IF NOT EXISTS Employee_Check (
                                              Employee_ID INT PRIMARY KEY,
                                              Employee_Name VARCHAR(100) NOT NULL,
    Department_ID INT NULL,
    Salary DECIMAL(10, 2),
    City VARCHAR(50)
    );

-- Q9: Insert new employee: 7, Anil, Department 101, salary 48000, city Hyderabad
INSERT INTO Employee (Employee_ID, Employee_Name, Department_ID, Salary, City)
VALUES (7, 'Anil', 101, 48000, 'Hyderabad');

-- Q10: Update Ravi's salary to 50000
UPDATE Employee
SET Salary = 50000
WHERE Employee_Name = 'Ravi';

-- Q11: Delete employee whose Employee_ID is 7
DELETE FROM Employee
WHERE Employee_ID = 7;

-- Q12: Select employees earning more than 45000
SELECT *
FROM Employee
WHERE Salary > 45000;

-- Q13: Select employees from Hyderabad or Vijayawada using IN
SELECT *
FROM Employee
WHERE City IN ('Hyderabad', 'Vijayawada');

-- Q14: Select employees whose salary is BETWEEN 40000 AND 60000
SELECT *
FROM Employee
WHERE Salary BETWEEN 40000 AND 60000;

-- Q15: Select employees whose names start with P using LIKE
SELECT *
FROM Employee
WHERE Employee_Name LIKE 'P%';

-- Q16: Select employees whose names contain the letter 'a'
SELECT *
FROM Employee
WHERE Employee_Name LIKE '%a%';

-- Q17: Display employees whose Department_ID is NULL
SELECT *
FROM Employee
WHERE Department_ID IS NULL;