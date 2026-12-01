# AI-Generated SQL Validation (SQL Assessment 3 – Part F & Task 6)

## 1. Join Employee & Department (Q41)
- **AI Draft:** `SELECT Employee_Name, Department_Name FROM Employee JOIN Department ON Employee.Department_ID = Department.Department_ID;`
- **Validation:** Table and column names match the schema (`Employee`, `Department`, `Department_ID`). Excludes employees with `Department_ID IS NULL` (such as Arjun) because an inner join only returns matching rows.

## 2. Average Salary per Department (Q42)
- **AI Draft:** `SELECT Department_Name, AVG(Salary) FROM Employee JOIN Department ON Employee.Department_ID = Department.Department_ID GROUP BY Department_Name;`
- **Validation:** `GROUP BY Department_Name` is present with `AVG(Salary)`. Grouping by `Department_ID, Department_Name` is even safer if two departments ever share a name.

## 3. Broken Aggregation Query Fix (Q43)
- **AI Output:** `SELECT Department_ID, AVG(Salary) FROM Employee;`
- **Issue:** Missing `GROUP BY Department_ID` alongside aggregate `AVG(Salary)`.
- **Corrected Query:**
  ```sql
  SELECT Department_ID, AVG(Salary) AS Avg_Salary
  FROM Employee
  GROUP BY Department_ID;