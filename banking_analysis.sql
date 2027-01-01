CREATE DATABASE Banking_Analysis;

USE Banking_Analysis;

CREATE TABLE Customers (
    Customer_ID INT PRIMARY KEY,
    Customer_Name VARCHAR(100),
    City VARCHAR(50),
    Gender VARCHAR(10),
    Registration_Date DATE
);

CREATE TABLE Accounts (
    Account_ID INT PRIMARY KEY,
    Customer_ID INT,
    Account_Type VARCHAR(50),
    Balance DECIMAL(12,2),
    Account_Status VARCHAR(30),
    FOREIGN KEY (Customer_ID) REFERENCES Customers(Customer_ID)
);

CREATE TABLE Transactions (
    Transaction_ID INT PRIMARY KEY,
    Account_ID INT,
    Transaction_Date DATE,
    Transaction_Type VARCHAR(30),
    Amount DECIMAL(12,2),
    Status VARCHAR(30),
    FOREIGN KEY (Account_ID) REFERENCES Accounts(Account_ID)
);

INSERT INTO Customers VALUES
(101, 'Rahul Sharma', 'Mumbai', 'Male', '2023-01-15'),
(102, 'Priya Patel', 'Pune', 'Female', '2023-02-20'),
(103, 'Amit Verma', 'Delhi', 'Male', '2023-03-10'),
(104, 'Sneha Singh', 'Mumbai', 'Female', '2023-04-05'),
(105, 'Karan Mehta', 'Ahmedabad', 'Male', '2023-05-12'),
(106, 'Neha Gupta', 'Pune', 'Female', '2023-06-18'),
(107, 'Vikram Rao', 'Delhi', 'Male', '2023-07-25'),
(108, 'Pooja Shah', 'Mumbai', 'Female', '2023-08-08'),
(109, 'Arjun Kumar', 'Bangalore', 'Male', '2023-09-14'),
(110, 'Meera Joshi', 'Pune', 'Female', '2023-10-22');

INSERT INTO Accounts VALUES
(201, 101, 'Savings', 50000, 'Active'),
(202, 102, 'Current', 75000, 'Active'),
(203, 103, 'Savings', 30000, 'Active'),
(204, 104, 'Salary', 45000, 'Active'),
(205, 105, 'Savings', 60000, 'Active'),
(206, 106, 'Current', 90000, 'Active'),
(207, 107, 'Savings', 25000, 'Inactive'),
(208, 108, 'Salary', 55000, 'Active'),
(209, 109, 'Current', 80000, 'Active'),
(210, 110, 'Savings', 40000, 'Inactive'),
(211, 101, 'Current', 100000, 'Active'),
(212, 102, 'Savings', 35000, 'Active');

INSERT INTO Transactions VALUES
(301, 201, '2025-01-05', 'Deposit', 10000, 'Completed'),
(302, 202, '2025-01-08', 'Withdrawal', 5000, 'Completed'),
(303, 203, '2025-01-12', 'Transfer', 12000, 'Failed'),
(304, 204, '2025-02-03', 'Deposit', 15000, 'Completed'),
(305, 205, '2025-02-10', 'Withdrawal', 8000, 'Pending'),
(306, 206, '2025-02-15', 'Deposit', 20000, 'Completed'),
(307, 207, '2025-03-01', 'Transfer', 7000, 'Completed'),
(308, 208, '2025-03-05', 'Withdrawal', 10000, 'Failed'),
(309, 209, '2025-03-12', 'Deposit', 25000, 'Completed'),
(310, 210, '2025-03-20', 'Transfer', 6000, 'Completed'),
(311, 211, '2025-04-02', 'Deposit', 30000, 'Completed'),
(312, 212, '2025-04-10', 'Withdrawal', 9000, 'Pending'),
(313, 201, '2025-04-15', 'Transfer', 11000, 'Completed'),
(314, 202, '2025-05-01', 'Deposit', 18000, 'Completed'),
(315, 203, '2025-05-12', 'Withdrawal', 4000, 'Completed'),
(316, 204, '2025-06-05', 'Transfer', 14000, 'Completed'),
(317, 205, '2025-06-18', 'Deposit', 22000, 'Failed'),
(318, 206, '2025-07-02', 'Withdrawal', 12000, 'Completed'),
(319, 209, '2025-07-15', 'Transfer', 16000, 'Completed'),
(320, 211, '2025-08-10', 'Withdrawal', 20000, 'Completed');



SELECT * FROM Customers;
SELECT * FROM Accounts;
SELECT * FROM Transactions;

BEGGINER Questions:
--- Find the total number of customers registered in the bank.
SELECT Count(*)AS Total_Number FROM Customers;

--- Find the total number of bank accounts.
SELECT COUNT(*)AS Total_Bank_Account_no FROM Accounts;

--- Find the total number of transactions recorded in the bank.
SELECT Count(*)AS Transactions_Records FROM Transactions;

--- Find the total amount of all transactions recorded in the bank.
SELECT SUM(Amount)AS  Total_Transaction_Amount FROM Transactions;

--- Find all transactions where the transaction status is Completed.
SELECT * FROM Transactions WHERE Status='Completed';

INTERMIADATE Questions:
--- Display each customer's name and their total number of bank accounts.
SELECT Customers.Customer_Name,Count(Accounts.Account_ID)AS  Total_Number_Bank_Account
FROM Customers JOIN Accounts ON Customers.Customer_ID = Accounts.Customer_ID
GROUP BY  Customers.Customer_Name;

---- Find the total transaction amount for each bank account.
SELECT Accounts.Account_id,ROUND(SUM(Transactions.Amount),2)AS Total_Transaction FROM transactions
JOIN Accounts ON transactions.Account_ID = Accounts.Account_ID
GROUP BY Accounts.Account_id;

--- Find the total transaction amount for each customer.
SELECT Customers.Customer_Name,SUM(Transactions.Amount)AS Transaction_Amount  FROM Customers JOIN Accounts
ON Customers.Customer_id=Accounts.Customer_ID
JOIN Transactions ON  Accounts.Account_ID=Transactions.Account_ID
GROUP BY Customers.Customer_Name;

--- Find the total transaction amount for each transaction type (Deposit, Withdrawal, Transfer).
SELECT Transactions.Transaction_Type,SUM(Transactions.Amount)AS total_Transaction FROM Accounts JOIN transactions
ON Accounts.Account_ID = transactions.Account_ID
GROUP BY  Transactions.Transaction_Type;

--- Find the number of transactions for each transaction status (Completed, Failed, Pending).
SELECT Status,Count(*)AS Number_Transaction  FROM Transactions GROUP BY Status;

ADVANCED Questions:


--- Find the top 3 customers based on their total transaction amount.
SELECT Customers.Customer_Name,Sum(Transactions.Amount)AS taotal_Transaction FROM Customers
JOIN Accounts ON Customers.Customer_ID = Accounts.Customer_ID
JOIN Transactions ON Accounts.Account_ID = Transactions.Account_ID
GROUP BY Customers.Customer_Name
ORDER BY SUM(Transactions.Amount)  DESC LIMIT 3;

--- Find customers whose total transaction amount is greater than ₹50,000.
SELECT Customers.Customer_Name,SUM(Transactions.Amount)AS Total_Amount FROM customers
JOIN Accounts ON customers.Customer_ID = Accounts.Customer_ID
JOIN Transactions ON Accounts.Account_ID = Transactions.Account_ID
GROUP BY Customers.Customer_Name
HAVING SUM(Transactions.Amount)>50000;

---- Find the highest transaction amount for each transaction type (Deposit, Withdrawal, Transfer).
SELECT Transaction_Type,MAX(Amount)AS Highest_Amount FROM Transactions  GROUP BY Transaction_Type ;

--- Find the customers who have never made any transactions.
SELECT Customers.customer_Name,Customers.Customer_id FROM customers LEFT JOIN Accounts
ON Customers.Customer_ID=Accounts.Customer_ID
LEFT JOIN Transactions ON
Accounts.Account_ID = Transactions.Account_ID
WHERE Transactions.Transaction_id IS NULL;


--- Find the total transaction amount for each customer, considering only Completed transactions,
--- and display the top 3 customers by amount.
SELECT Customers.Customer_Name,Customers.Customer_ID,SUM(Transactions.Amount)AS Total_Transasction FROM Customers JOIN
Accounts ON Customers.Customer_ID = Accounts.Customer_ID
JOIN transactions ON Accounts.Account_ID = transactions.Account_ID
WHERE Status='Completed'
GROUP BY Customers.Customer_Name,Customers.Customer_ID
ORDER BY SUM(Transactions.Amount) DESC LIMIT 3;




