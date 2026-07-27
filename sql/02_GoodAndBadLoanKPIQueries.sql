/*==============================================================
                    GOOD LOAN KPIs
==============================================================*/

-- Good Loan Percentage
-- Multiply by 100.0 instead of 100 to force SQL Server to perform
-- floating-point division. Otherwise, integer division would
-- truncate the decimal part and return an incorrect percentage.

SELECT
    COUNT(CASE WHEN loan_status IN ('Fully Paid', 'Current') THEN 1 END) * 100.0
    / COUNT(*) AS Good_Loan_Percentage
FROM bank_loan_data;

-- Total Good Loan Applications
SELECT
    COUNT(loan_amount) AS Good_Loan_Applications
FROM bank_loan_data
WHERE loan_status IN ('Fully Paid', 'Current');

-- Total Good Loan Funded Amount
SELECT
    SUM(loan_amount) AS Good_Loan_Funded_Amount
FROM bank_loan_data
WHERE loan_status IN ('Fully Paid', 'Current');

-- Total Good Loan Amount Received
SELECT
    SUM(total_payment) AS Good_Loan_Amount_Received
FROM bank_loan_data
WHERE loan_status IN ('Fully Paid', 'Current');


/*==============================================================
                     BAD LOAN KPIs
==============================================================*/

-- Bad Loan Percentage
-- Multiply by 100.0 instead of 100 to force SQL Server to perform
-- floating-point division. Otherwise, integer division would
-- truncate the decimal part and return an incorrect percentage.

SELECT
    COUNT(CASE WHEN loan_status = 'Charged Off' THEN 1 END) * 100.0
    / COUNT(*) AS Bad_Loan_Percentage
FROM bank_loan_data;

-- Total Bad Loan Applications
SELECT
    COUNT(loan_amount) AS Bad_Loan_Applications
FROM bank_loan_data
WHERE loan_status = 'Charged Off';

-- Total Bad Loan Funded Amount
SELECT
    SUM(loan_amount) AS Bad_Loan_Funded_Amount
FROM bank_loan_data
WHERE loan_status = 'Charged Off';

-- Total Bad Loan Amount Received
SELECT
    SUM(total_payment) AS Bad_Loan_Amount_Received
FROM bank_loan_data
WHERE loan_status = 'Charged Off';