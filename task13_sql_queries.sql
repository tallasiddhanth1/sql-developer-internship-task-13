create database task13_sql_queries;
use task13_sql_queries;
CREATE TABLE accounts (
    account_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    balance DECIMAL(10,2)
);
desc accounts;
INSERT INTO accounts VALUES
(1, 'Rahul', 10000),
(2, 'Anita', 5000);
select * from accounts;
START TRANSACTION;
UPDATE accounts
SET balance = balance - 2000
WHERE account_id = 1;
UPDATE accounts
SET balance = balance + 2000
WHERE account_id = 2;
COMMIT;
select * from accounts;
START TRANSACTION;
UPDATE accounts
SET balance = balance - 2000
WHERE account_id = 1;
UPDATE accounts
SET balance = balance + 2000
WHERE account_id = 99; 
ROLLBACK;
select * from accounts;
SELECT @@autocommit;
SET autocommit = 0;
UPDATE accounts SET balance = 10000 WHERE account_id = 1;
UPDATE accounts SET balance = 5000 WHERE account_id = 2;
COMMIT;
START TRANSACTION;
UPDATE accounts
SET balance = balance - 2000
WHERE account_id = 1;
UPDATE accounts
SET balance = balance + 2000
WHERE account_id = 2;
ROLLBACK;
SELECT * FROM accounts;
SHOW TABLE STATUS WHERE Name = 'accounts';