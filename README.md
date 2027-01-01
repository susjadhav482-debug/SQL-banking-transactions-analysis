# SQL Banking Transactions Analysis

SQL analysis of banking data using MySQL and DataGrip. This project explores customers, accounts, and transactions to find patterns in deposits, withdrawals, failed transactions, and account activity.

## Tables Used
- customers
- accounts
- transactions

## Questions Answered
- Which customers have the highest total deposits?
- What is the total transaction amount by type and status?
- How many transactions failed, and what was their total value?
- Which account types and cities generate the most activity?
- Who are the top customers by account balance?

## SQL Concepts Used
- JOINs across customers, accounts, and transactions
- GROUP BY and HAVING
- Aggregate functions: SUM, COUNT, AVG, MAX
- CASE WHEN for transaction categorization
- Subqueries and ORDER BY with LIMIT

## File
- `banking_analysis.sql` - table creation, sample data, and all analysis queries

## Tools
- MySQL
- DataGrip
