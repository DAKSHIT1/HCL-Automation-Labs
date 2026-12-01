USE hcl_sql_assessment;

-- Setup demo accounts table for transaction practice (Q35, Q36, Q40, Task 5)
DROP TABLE IF EXISTS Accounts;
CREATE TABLE Accounts (
                          Account_ID VARCHAR(10) PRIMARY KEY,
                          Account_Holder VARCHAR(100) NOT NULL,
                          Balance DECIMAL(12, 2) NOT NULL CHECK (Balance >= 0)
);

INSERT INTO Accounts (Account_ID, Account_Holder, Balance) VALUES
                                                               ('ACC_A', 'Account A', 25000.00),
                                                               ('ACC_B', 'Account B', 15000.00);

-- Q35 & Task 5 (COMMIT): Transfer 5000 from Account A to Account B
START TRANSACTION;

UPDATE Accounts
SET Balance = Balance - 5000.00
WHERE Account_ID = 'ACC_A';

UPDATE Accounts
SET Balance = Balance + 5000.00
WHERE Account_ID = 'ACC_B';

COMMIT;

SELECT * FROM Accounts;

-- Q36, Q40 & Task 5 (ROLLBACK): Demonstrate undoing an incomplete/bad transfer
START TRANSACTION;

UPDATE Accounts
SET Balance = Balance - 999999.00
WHERE Account_ID = 'ACC_A';

-- Undo changes before committing
ROLLBACK;

SELECT * FROM Accounts;