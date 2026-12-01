USE hcl_sql_assessment;

-- Q18: INNER JOIN to display employee names with department names
SELECT e.Employee_Name, d.Department_Name
FROM Employee e
         INNER JOIN Department d
                    ON e.Department_ID = d.Department_ID;

-- Q19: LEFT JOIN to display all employees, including employees without a department
SELECT e.Employee_Name, d.Department_Name
FROM Employee e
         LEFT JOIN Department d
                   ON e.Department_ID = d.Department_ID;

-- Q20: RIGHT JOIN to display all departments, including departments without employees
SELECT e.Employee_Name, d.Department_Name
FROM Employee e
         RIGHT JOIN Department d
                    ON e.Department_ID = d.Department_ID;

-- Q21: FULL OUTER JOIN equivalent in MySQL using LEFT JOIN, RIGHT JOIN, and UNION
SELECT e.Employee_ID, e.Employee_Name, d.Department_ID, d.Department_Name
FROM Employee e
         LEFT JOIN Department d
                   ON e.Department_ID = d.Department_ID
UNION
SELECT e.Employee_ID, e.Employee_Name, d.Department_ID, d.Department_Name
FROM Employee e
         RIGHT JOIN Department d
                    ON e.Department_ID = d.Department_ID;

-- Q22: Display employee count for each department using GROUP BY
SELECT d.Department_Name, COUNT(e.Employee_ID) AS Employee_Count
FROM Department d
         LEFT JOIN Employee e
                   ON d.Department_ID = e.Department_ID
GROUP BY d.Department_ID, d.Department_Name;

-- Q23: Display average salary for each department
SELECT d.Department_Name, AVG(e.Salary) AS Avg_Salary
FROM Department d
         LEFT JOIN Employee e
                   ON d.Department_ID = e.Department_ID
GROUP BY d.Department_ID, d.Department_Name;

-- Q24: Display departments having more than one employee using HAVING
SELECT d.Department_Name, COUNT(e.Employee_ID) AS Employee_Count
FROM Department d
         JOIN Employee e
              ON d.Department_ID = e.Department_ID
GROUP BY d.Department_ID, d.Department_Name
HAVING COUNT(e.Employee_ID) > 1;

-- Q25: Find maximum and minimum salary
SELECT MAX(Salary) AS Max_Salary, MIN(Salary) AS Min_Salary
FROM Employee;

-- Q26: Calculate total salary expenditure by department
SELECT d.Department_Name, COALESCE(SUM(e.Salary), 0) AS Total_Salary_Expenditure
FROM Department d
         LEFT JOIN Employee e
                   ON d.Department_ID = e.Department_ID
GROUP BY d.Department_ID, d.Department_Name;

-- Q27: Display department names and the count of employees earning more than 50000
SELECT d.Department_Name, COUNT(e.Employee_ID) AS High_Earners_Count
FROM Department d
         LEFT JOIN Employee e
                   ON d.Department_ID = e.Department_ID
                       AND e.Salary > 50000
GROUP BY d.Department_ID, d.Department_Name;