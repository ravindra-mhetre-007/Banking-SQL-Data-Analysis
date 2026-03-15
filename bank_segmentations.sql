
-- Customer Segmentation by Balance
SELECT 
    c.customer_id,
    c.first_name,
    a.balance,
    CASE
        WHEN a.balance >= 50000 THEN 'High Value Customer'
        WHEN a.balance BETWEEN 20000 AND 49999 THEN 'Medium Value Customer'
        ELSE 'Low Value Customer'
    END AS customer_segment
FROM customers c
JOIN accounts a
ON c.customer_id = a.customer_id;

-- Customers with Highest Balance
SELECT
	c.first_name,
	c.last_name,
	a.balance
FROM customers c
JOIN accounts a
ON c.customer_id=a.customer_id
ORDER BY a.balance DESC
LIMIT 10;

-- Branch Wise Total Balance
SELECT 
	b.branch_name,
SUM(a.balance) AS total_balance
FROM branches b
JOIN accounts a
ON b.branch_id=a.branch_id
GROUP BY b.branch_name;

-- Customers With Loan
SELECT
	c.first_name,
    l.loan_type,
    l.loan_amount
FROM customers c
JOIN loans l
ON c.customer_id = l.customer_id;

-- Loan Segmentation by Amount
SELECT
	loan_type,
    loan_amount,
CASE
	WHEN loan_amount >= 700000 THEN 'High Loan'
    WHEN loan_amount BETWEEN 300000 AND 699999 THEN 'Medium Loan'
    ELSE 'Low Loan'
END AS Loan_Segment
FROM loans;

-- Customers Without Loan
SELECT
	c.first_name,
    c.last_name
FROM customers c
JOIN loans l
ON c.customer_id = l.customer_id
WHERE l.loan_id IS NULL;

-- Total Transactions per Account
SELECT * FROM transactions;
SELECT
	account_id,
COUNT(*) AS Total_Transactions
FROM transactions
GROUP BY account_id;

-- Deposit vs Withdraw Summary
SELECT
	transaction_type,
SUM(amount) AS Total_Amount
FROM transactions
GROUP BY transaction_type;

-- Top 5 Loan Customers
SELECT 
	c.first_name,
	l.loan_amount
FROM customers c
JOIN loans l
ON c.customer_id = l.customer_id
ORDER BY l.loan_amount DESC
LIMIT 5;

-- Customers per City
SELECT * FROM customers;
SELECT
	city,
COUNT(*) AS Total_Customer
FROM customers
GROUP BY city;

-- Branch Wise Account Count
SELECT
	branch_id,
COUNT(*) AS Total_accounts
FROM accounts
GROUP BY branch_id;

-- Average Account Balance
SELECT
AVG(balance) AS Avg_Amount
FROM accounts;

-- Average Account Balance
SELECT 
	c.first_name,
    a.balance
FROM customers c
JOIN accounts a
ON c.customer_id = a.customer_id
WHERE a.balance > 60000;

-- Pending Loans
SELECT * FROM loans;
SELECT
	customer_id,
    loan_amount
FROM loans
WHERE loan_status = 'Pending';

-- Customers With Both Loan and Account
SELECT
	c.first_name,
    a.balance,
    l.loan_amount
FROM customers c
JOIN accounts a
ON c.customer_id = a.customer_id
JOIN loans l
ON c.customer_id = l.customer_id;

-- Transaction Percent Rank
SELECT
	amount,
PERCENT_RANK() OVER (ORDER BY amount) AS PERCENT_RANK_
FROM transactions;

-- Top 3 Customers by Balance
SELECT *
FROM(
	SELECT
		c.first_name,
        a.balance,
	RANK() OVER (ORDER BY a.balance DESC) RANK_
    FROM customers c
    JOIN accounts a
    ON c.customer_id = a.customer_id) T
WHERE RANK_ <= 3;


    






