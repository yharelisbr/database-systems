-- Database Systems Assignment 4 
-- Yharelis Ribic

-- 1. Create Database
CREATE DATABASE Banking;
USE Banking;

-- 2. Create Customers Table
CREATE TABLE Customers (
    customer_id VARCHAR(5) PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50)
);

-- 3. Create Indexes for Fast Lookup
CREATE INDEX idx_last_name ON Customers(last_name);
CREATE INDEX idx_full_name ON Customers(last_name, first_name);

-- Insert Customers
INSERT INTO Customers (customer_id, first_name, last_name) VALUES
('C001', 'Ben', 'Chang'),
('C002', 'Gwen', 'Stacy'),
('C003', 'Peter', 'Parker'),
('C004', 'Robert', 'Langdon'),
('C005', 'Vivian', 'Banks'),
('C006', 'Chidi', 'Anagonye'),
('C007', 'Valerie', 'Frizzle');

-- 4. Create Accounts Table
CREATE TABLE Accounts (
    account_id VARCHAR(10) PRIMARY KEY,
    customer_id VARCHAR(10),
    account_type VARCHAR(20),
    balance DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- Give customers A (Ben), B (Gwen), and C (Peter) two accounts each
INSERT INTO Accounts (account_id, customer_id, account_type, balance) VALUES
('A001', 'C001', 'Checking', 1000.00),
('A002', 'C001', 'Savings', 2500.00),
('A003', 'C002', 'Mortgage', -150000.00),
('A004', 'C002', 'Credit Card', 500.00),
('A005', 'C003', 'Checking', 800.00),
('A006', 'C003', 'Savings', 1200.00);

-- 5. Create Transactions Table
CREATE TABLE Transactions (
    transaction_id VARCHAR(10) PRIMARY KEY,
    account_id VARCHAR(10),
    transaction_type VARCHAR(20),
    amount DECIMAL(10,2),
    transaction_date DATE,
    FOREIGN KEY (account_id) REFERENCES Accounts(account_id)
);

-- 6. Insert Transactions (each account type has at least one transaction)
INSERT INTO Transactions (transaction_id, account_id, transaction_type, amount, transaction_date) VALUES
('T001', 'A001', 'Credit', 200.00, '2025-10-01'),    -- Checking
('T002', 'A002', 'Debit', 50.00, '2025-10-02'),      -- Savings
('T003', 'A003', 'Debit', 1000.00, '2025-10-03'),    -- Mortgage
('T004', 'A004', 'Credit', 300.00, '2025-10-04'),    -- Credit Card
('T005', 'A005', 'Transfer', 150.00, '2025-10-05');  -- Covers 'Transfer' type

-- UPDATE and DELETE examples
-- Update a customer's account balance
UPDATE Accounts
SET balance = balance + 200.00
WHERE account_id = 'A001';

-- Delete a test transaction
DELETE FROM Transactions
WHERE transaction_id = 'T005';

-- 
SELECT * FROM Customers;
SELECT * FROM Accounts;
SELECT * FROM Transactions;
