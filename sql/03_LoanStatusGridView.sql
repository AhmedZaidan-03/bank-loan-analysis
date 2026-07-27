/*==============================================================
                BANK LOAN REPORT | OVERVIEW
==============================================================*/


/*==============================================================
                LOAN STATUS GRID VIEW
==============================================================*/

SELECT
    loan_status,
    COUNT(*) AS Total_Loan_Applications,
    SUM(loan_amount) AS Total_Funded_Amount,
    SUM(total_payment) AS Total_Amount_Received,
    AVG(int_rate * 100) AS Avg_Interest_Rate,
    AVG(dti * 100) AS Avg_DTI
FROM bank_loan_data
GROUP BY loan_status;


/*==============================================================
                MONTHLY OVERVIEW
==============================================================*/

SELECT
    MONTH(issue_date) AS Month_Number,
    DATENAME(MONTH, issue_date) AS Month_Name,
    COUNT(*) AS Total_Loan_Applications,
    SUM(loan_amount) AS Total_Funded_Amount,
    SUM(total_payment) AS Total_Amount_Received
FROM bank_loan_data
GROUP BY
    MONTH(issue_date),
    DATENAME(MONTH, issue_date)
ORDER BY
    MONTH(issue_date);


/*==============================================================
                STATE ANALYSIS
==============================================================*/

SELECT
    address_state,
    COUNT(*) AS Total_Loan_Applications,
    SUM(loan_amount) AS Total_Funded_Amount,
    SUM(total_payment) AS Total_Amount_Received
FROM bank_loan_data
GROUP BY address_state
ORDER BY address_state;


/*==============================================================
                LOAN TERM ANALYSIS
==============================================================*/

SELECT
    term,
    COUNT(*) AS Total_Loan_Applications,
    SUM(loan_amount) AS Total_Funded_Amount,
    SUM(total_payment) AS Total_Amount_Received
FROM bank_loan_data
GROUP BY term;


/*==============================================================
                EMPLOYMENT LENGTH ANALYSIS
==============================================================*/

SELECT
    emp_length,
    COUNT(*) AS Total_Loan_Applications,
    SUM(loan_amount) AS Total_Funded_Amount,
    SUM(total_payment) AS Total_Amount_Received
FROM bank_loan_data
GROUP BY emp_length
ORDER BY emp_length DESC;


/*==============================================================
                LOAN PURPOSE ANALYSIS
==============================================================*/

SELECT
    purpose,
    COUNT(*) AS Total_Loan_Applications,
    SUM(loan_amount) AS Total_Funded_Amount,
    SUM(total_payment) AS Total_Amount_Received
FROM bank_loan_data
GROUP BY purpose
ORDER BY purpose DESC;


/*==============================================================
                HOME OWNERSHIP ANALYSIS
==============================================================*/

SELECT
    home_ownership,
    COUNT(*) AS Total_Loan_Applications,
    SUM(loan_amount) AS Total_Funded_Amount,
    SUM(total_payment) AS Total_Amount_Received
FROM bank_loan_data
GROUP BY home_ownership
ORDER BY home_ownership DESC;