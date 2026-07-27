-- ============================
-- Total Loan Applications
-- ============================

SELECT COUNT(id) AS Total_Loan_Applications
FROM bank_loan_data;

-- MTD
SELECT COUNT(id) AS MTD_Loan_Applications
FROM bank_loan_data
WHERE MONTH(issue_date) = 12;

-- Previous Month
SELECT COUNT(id) AS PMTD_Loan_Applications
FROM bank_loan_data
WHERE MONTH(issue_date) = 11;


-- ============================
-- Total Funded Amount
-- ============================

SELECT SUM(loan_amount) AS Total_Funded_Amount
FROM bank_loan_data;

-- MTD
SELECT SUM(loan_amount) AS MTD_Funded_Amount
FROM bank_loan_data
WHERE MONTH(issue_date) = 12;

-- Previous Month
SELECT SUM(loan_amount) AS PMTD_Funded_Amount
FROM bank_loan_data
WHERE MONTH(issue_date) = 11;


-- ============================
-- Total Amount Received
-- ============================

SELECT SUM(total_payment) AS Total_Amount_Received
FROM bank_loan_data;

-- MTD
SELECT SUM(total_payment) AS MTD_Amount_Received
FROM bank_loan_data
WHERE MONTH(issue_date) = 12;

-- Previous Month
SELECT SUM(total_payment) AS PMTD_Amount_Received
FROM bank_loan_data
WHERE MONTH(issue_date) = 11;


-- ============================
-- Average Interest Rate
-- ============================

SELECT ROUND(AVG(int_rate) * 100, 2) AS Avg_Interest_Rate
FROM bank_loan_data;

-- MTD
SELECT ROUND(AVG(int_rate) * 100, 2) AS MTD_Avg_Interest_Rate
FROM bank_loan_data
WHERE MONTH(issue_date) = 12;

-- Previous Month
SELECT ROUND(AVG(int_rate) * 100, 2) AS PMTD_Avg_Interest_Rate
FROM bank_loan_data
WHERE MONTH(issue_date) = 11;


-- ============================
-- Average Debt-to-Income Ratio
-- ============================

SELECT ROUND(AVG(dti) * 100, 2) AS Avg_DTI
FROM bank_loan_data;

-- MTD
SELECT ROUND(AVG(dti) * 100, 2) AS MTD_Avg_DTI
FROM bank_loan_data
WHERE MONTH(issue_date) = 12;

-- Previous Month
SELECT ROUND(AVG(dti) * 100, 2) AS PMTD_Avg_DTI
FROM bank_loan_data
WHERE MONTH(issue_date) = 11;