-- Phan 4.1: tao schema va 3 bang
CREATE SCHEMA w15_homework;

CREATE TABLE w15_homework.branches (
    branch_id TEXT PRIMARY KEY,
    branch_name TEXT NOT NULL
);

CREATE TABLE w15_homework.customers (
    customer_id TEXT PRIMARY KEY,
    customer_name TEXT NOT NULL,
    branch_id TEXT NOT NULL REFERENCES w15_homework.branches (branch_id)
);

CREATE TABLE w15_homework.accounts (
    account_id TEXT PRIMARY KEY,
    account_type TEXT NOT NULL,
    customer_id TEXT NOT NULL REFERENCES w15_homework.customers (customer_id)
);

-- Phan 4.2: nap tu bang Excel, bang cha truoc bang con sau
INSERT INTO w15_homework.branches (branch_id, branch_name)
SELECT DISTINCT branch_id, branch_name
FROM w15_input.account_export;

INSERT INTO w15_homework.customers (customer_id, customer_name, branch_id)
SELECT DISTINCT customer_id, customer_name, branch_id
FROM w15_input.account_export;

INSERT INTO w15_homework.accounts (account_id, account_type, customer_id)
SELECT account_id, account_type, customer_id
FROM w15_input.account_export;

SELECT * FROM w15_homework.branches ORDER BY branch_id;
SELECT * FROM w15_homework.customers ORDER BY customer_id;
SELECT * FROM w15_homework.accounts ORDER BY account_id;

-- Q1: khach hang va chi nhanh quan ly (3 dong)
SELECT c.customer_id, c.customer_name, b.branch_name
FROM w15_homework.customers AS c
INNER JOIN w15_homework.branches AS b ON b.branch_id = c.branch_id
ORDER BY c.customer_id;

-- Q2: tai khoan va ten chu tai khoan (5 dong)
SELECT a.account_id, a.account_type, c.customer_name
FROM w15_homework.accounts AS a
INNER JOIN w15_homework.customers AS c ON c.customer_id = a.customer_id
ORDER BY a.account_id;

-- Q3: ghep lai du 6 cot nhu bang Excel (5 dong)
SELECT
    a.account_id,
    a.account_type,
    c.customer_id,
    c.customer_name,
    b.branch_id,
    b.branch_name
FROM w15_homework.accounts AS a
INNER JOIN w15_homework.customers AS c ON c.customer_id = a.customer_id
INNER JOIN w15_homework.branches AS b ON b.branch_id = c.branch_id
ORDER BY a.account_id;

-- Q4: them Dung chua co tai khoan, roi liet ke tat ca khach hang (6 dong)
INSERT INTO w15_homework.customers (customer_id, customer_name, branch_id)
VALUES ('C04', 'Dung', 'B02');

SELECT c.customer_id, c.customer_name, a.account_id, a.account_type
FROM w15_homework.customers AS c
LEFT JOIN w15_homework.accounts AS a ON a.customer_id = c.customer_id
ORDER BY c.customer_id, a.account_id;
