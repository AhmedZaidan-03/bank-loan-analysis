# 📊 Bank Loan Analysis Dashboard

An end-to-end Business Intelligence project that analyzes bank loan data using **Microsoft SQL Server** and **Power BI**. The project transforms raw loan data into interactive dashboards that provide actionable insights into loan portfolio performance, lending trends, and loan quality.

---

# 📌 Project Overview

This project demonstrates a complete Business Intelligence workflow, from data preparation and SQL validation to data modeling and interactive dashboard development in Power BI.

Business KPIs were first calculated using SQL Server and then recreated in DAX. The SQL results were used to validate the Power BI calculations, ensuring the accuracy and consistency of all key metrics.

The final solution enables business users to monitor lending performance, evaluate loan quality, analyze borrower characteristics, and support data-driven decision-making through interactive dashboards.

---

# 🎯 Business Objectives

This project aims to answer key business questions, including:

- How many loan applications have been received?
- How much money has been funded?
- How much money has been repaid?
- What percentage of loans are classified as Good Loans or Bad Loans?
- Which states generate the highest lending activity?
- Which employment groups borrow the most?
- Which loan terms are the most common?
- How has lending performance changed over time?

---

# 🛠 Technologies Used

| Category | Technology |
|----------|------------|
| Database | Microsoft SQL Server |
| Query Tool | SQL Server Management Studio (SSMS) |
| Data Visualization | Power BI Desktop |
| Data Transformation | Power Query |
| Data Modeling | Star Schema |
| Languages | SQL, DAX |
| Additional Tool | Microsoft Excel |

---

# 📂 Dataset

The dataset contains thousands of bank loan records. Each row represents a single loan application.

## Dataset Columns

| Column | Description |
|---------|-------------|
| `id` | Unique identifier for each loan application. |
| `address_state` | U.S. state where the borrower resides. |
| `application_type` | Indicates whether the loan application was submitted individually or jointly. |
| `emp_length` | Borrower's employment length in years. |
| `emp_title` | Borrower's job title at the time of application. |
| `grade` | Loan grade assigned based on the borrower's credit risk. |
| `sub_grade` | More detailed classification within each loan grade. |
| `home_ownership` | Borrower's home ownership status (e.g., Rent, Mortgage, Own). |
| `issue_date` | Date when the loan was issued. |
| `last_credit_pull_date` | Date of the most recent credit report pulled by the lender. |
| `last_payment_date` | Date of the borrower's most recent loan payment. |
| `loan_status` | Current status of the loan (e.g., Fully Paid, Current, Charged Off). |
| `next_payment_date` | Scheduled date of the next loan payment. |
| `member_id` | Unique identifier assigned to the borrower. |
| `purpose` | Purpose of the loan (e.g., Debt Consolidation, Credit Card, Home Improvement). |
| `sub_grade` | Detailed credit risk category within the assigned loan grade. |
| `term` | Loan repayment period (e.g., 36 or 60 months). |
| `verification_status` | Indicates whether the borrower's income has been verified. |
| `annual_income` | Borrower's reported annual income. |
| `dti` | Debt-to-Income (DTI) ratio, representing the borrower's monthly debt obligations relative to income. |
| `installment` | Fixed monthly payment amount for the loan. |
| `int_rate` | Annual interest rate applied to the loan. |
| `loan_amount` | Total amount borrowed by the customer. |
| `total_acc` | Total number of credit accounts held by the borrower. |
| `total_payment` | Total amount repaid by the borrower, including principal and interest. |

---

# 🔄 Project Workflow

```text
Raw Dataset
      │
      ▼
Import Data into SQL Server
      │
      ▼
Calculate & Validate Business KPIs with SQL
      │
      ▼
Import Data into Power BI
      │
      ▼
Data Modeling
      │
      ▼
Develop DAX Measures
      │
      ▼
Validate DAX Results Against SQL
      │
      ▼
Build Interactive Dashboards
```

---

# 📊 Dashboard Pages

## 1. Overview

Provides an interactive overview of the bank's lending performance through dynamic visualizations and KPI-driven analysis.

### Features

- Dynamic KPI Selection
- Monthly Lending Trends
- Regional Analysis by State
- Loan Term Distribution
- Employment Length Analysis
- Home Ownership Analysis
- Interactive Filters

![Overview Dashboard](images/01_Total_Loan_Applications.png)

---

## 2. Summary

Provides an executive summary of the loan portfolio with key performance indicators and loan quality analysis.

### Features

- Total Loan Applications
- Total Funded Amount
- Total Amount Received
- Average Interest Rate
- Good Loan vs Bad Loan Analysis

![Summary Dashboard](images/03_Quality_Analysis.png)

---

# 📈 Key Performance Indicators (KPIs)

The dashboards include the following KPIs:

- Total Loan Applications
- Month-to-Date (MTD) Applications
- Month-over-Month (MoM) Growth
- Total Funded Amount
- Total Amount Received
- Average Interest Rate
- Good Loan Percentage
- Bad Loan Percentage
- Good Loan Funded Amount
- Bad Loan Funded Amount

---

# 🗄 SQL Validation

Microsoft SQL Server was used to validate the business metrics implemented in the Power BI report.

Key Performance Indicators (KPIs) were first calculated using SQL queries and then recreated in DAX. The SQL results were compared with the corresponding DAX measures to ensure the accuracy and consistency of the Power BI calculations.

The project includes SQL scripts for:

- Summary KPI validation
- Good Loan and Bad Loan KPI validation
- Loan Status Summary validation

### SQL Concepts Used

- SELECT
- WHERE
- GROUP BY
- ORDER BY
- COUNT()
- SUM()
- AVG()
- CASE
- DATEPART()
- DATENAME()
- Aggregate Functions

---

# 📊 Power BI Features

The Power BI solution includes:

- Power Query
- Star Schema Data Model
- Relationships
- Date Table
- DAX Measures
- KPI Cards
- Dynamic Measure Selection
- Line Charts
- Filled Maps
- Bar Charts
- Donut Charts
- Tree Maps
- Interactive Slicers
- Navigation Buttons
- Time Intelligence

---

# 💡 Business Insights

The dashboards enable stakeholders to:

- Monitor lending performance over time.
- Identify high-risk and low-risk loans.
- Compare lending activity across states.
- Analyze borrower repayment behavior.
- Identify seasonal lending trends.
- Understand customer borrowing characteristics.
- Support data-driven lending decisions.

---

# 📁 Repository Structure

```text
Bank-Loan-Analysis/
│
├── data/
│   ├── financial_loan.csv
│   └── financial_loan.xlsx
│
├── images/
│   ├── 01_Total_Loan_Applications.png
│   ├── 02_Total_Funded_Amount.png
│   ├── 03_Quality_Analysis.png
│   ├── 04_Model_View.png
│   └── 05_Bank_Logo.png
│
├── powerbi/
│   └── BankLoanDashboard.pbix
│
├── sql/
│   ├── 01_SummaryKPIQueries.sql
│   ├── 02_GoodAndBadLoanKPIQueries.sql
│   └── 03_LoanStatusGridView.sql
│
├── README.md
└── .gitattributes
```

---

# 🎓 Skills Demonstrated

This project demonstrates practical experience in:

- SQL Query Writing
- Relational Database Design
- Business Intelligence
- Data Modeling
- DAX Development
- Time Intelligence
- Interactive Dashboard Design
- KPI Reporting
- Financial Data Analysis

---

# 🚀 Learning Outcomes

Through this project I gained hands-on experience in:

- Building an end-to-end Business Intelligence solution.
- Writing business-oriented SQL queries.
- Developing reusable DAX measures.
- Creating interactive Power BI dashboards.
- Designing KPI-driven reports.
- Transforming raw banking data into actionable business insights.

---


# 👤 Author

**Ahmed Zaidan**

Data Analyst Student