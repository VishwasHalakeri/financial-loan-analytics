# Data Dictionary

## Project

Bank Lending Analytics & Risk Intelligence

## Objective

The purpose of this data dictionary is to document every column available in the Lending Club Loan dataset before beginning ETL.

This document helps to:

- Understand the business meaning of each column
- Classify columns into fact and dimension tables
- Plan data cleaning and transformations
- Design the star schema
- Support SQL, Power BI, and interview preparation

---

## Dataset Overview

| Item | Value |
|------|-------|
| Industry | Banking & Financial Services |
| Dataset | Lending Club Loan Dataset |
| Rows | 10,000 |
| Columns | 56 |
| Granularity | One row represents one loan |
| Primary Objective | Loan Portfolio & Risk Analytics |

---

# 1. Technical Columns

These columns are used for technical purposes rather than business analysis.

| Column Name | Business Meaning | Category | Keep | Star Schema Table | ETL Action |
|--------------|------------------|----------|------|-------------------|------------|
| Unnamed: 0 | Automatically generated row index during CSV export | Technical | No | Remove | Drop the column because it has no business value |

---

# 2. Customer Information

These columns describe the borrower and help analyze customer demographics, income, employment, and home ownership.

| Column Name | Business Meaning | Category | Keep | Star Schema Table | ETL Action |
|--------------|------------------|----------|------|-------------------|------------|
| emp_title | Borrower's occupation or job title | Customer | Yes | Dim_Customer | Standardize text and handle missing values |
| emp_length | Number of years employed | Customer | Yes | Dim_Customer | Standardize employment categories |
| state | State where the borrower resides | Geography | Yes | Dim_Location | Standardize state codes |
| homeownership | Home ownership status (Rent, Mortgage, Own) | Customer | Yes | Dim_Customer | Validate category values |
| annual_income | Borrower's annual income | Customer | Yes | Dim_Customer | Check for missing values and outliers |
| verified_income | Indicates whether annual income has been verified | Customer | Yes | Dim_Customer | Standardize values |
| annual_income_joint | Combined annual income for joint applications | Customer | Yes | Dim_Customer | Handle missing values for individual applicants |
| verification_income_joint | Income verification status for joint applicants | Customer | Yes | Dim_Customer | Handle missing values |

---

# 3. Credit Profile Information

These columns describe the borrower's credit history and financial behaviour before the loan was issued.

| Column Name | Business Meaning | Category | Keep | Star Schema Table | ETL Action |
|--------------|------------------|----------|------|-------------------|------------|
| debt_to_income | Debt-to-income ratio of the borrower | Credit Risk | Yes | Dim_Customer | Validate numeric values |
| debt_to_income_joint | Combined debt-to-income ratio for joint applications | Credit Risk | Yes | Dim_Customer | Handle missing values |
| delinq_2y | Number of delinquencies in the past two years | Credit Risk | Yes | Dim_Customer | Check for invalid values |
| months_since_last_delinq | Months since the last delinquency | Credit Risk | Yes | Dim_Customer | Handle missing values |
| earliest_credit_line | Date when the borrower opened the first credit account | Credit History | Yes | Dim_Customer | Convert to date format |
| inquiries_last_12m | Number of credit inquiries in the previous 12 months | Credit Risk | Yes | Dim_Customer | Validate numeric values |
| months_since_90d_late | Months since last payment was over 90 days late | Credit Risk | Yes | Dim_Customer | Handle missing values |
| account_never_delinq_percent | Percentage of accounts that have never been delinquent | Credit Risk | Yes | Dim_Customer | Validate percentage values |
| tax_liens | Number of tax liens recorded | Credit Risk | Yes | Dim_Customer | Validate numeric values |
| public_record_bankrupt | Number of public bankruptcy records | Credit Risk | Yes | Dim_Customer | Validate numeric values |

---

# 4. Account Information

These columns describe the borrower's existing credit accounts and banking relationships.

| Column Name | Business Meaning | Category | Keep | Star Schema Table | ETL Action |
|--------------|------------------|----------|------|-------------------|------------|
| total_credit_lines | Total number of credit accounts | Account | Yes | Dim_Account | Validate values |
| open_credit_lines | Number of currently open credit accounts | Account | Yes | Dim_Account | Validate values |
| total_credit_limit | Total available credit limit | Account | Yes | Dim_Account | Check outliers |
| total_credit_utilized | Amount of credit currently utilized | Account | Yes | Dim_Account | Check outliers |
| num_collections_last_12m | Collections reported during the previous 12 months | Account | Yes | Dim_Account | Validate values |
| num_historical_failed_to_pay | Historical missed payment count | Account | Yes | Dim_Account | Validate values |
| current_accounts_delinq | Number of currently delinquent accounts | Account | Yes | Dim_Account | Validate values |
| total_collection_amount_ever | Total amount ever sent to collections | Account | Yes | Dim_Account | Check outliers |
| current_installment_accounts | Number of active installment accounts | Account | Yes | Dim_Account | Validate values |
| accounts_opened_24m | Accounts opened during the previous 24 months | Account | Yes | Dim_Account | Validate values |
| months_since_last_credit_inquiry | Months since last credit inquiry | Account | Yes | Dim_Account | Handle missing values |
| num_satisfactory_accounts | Number of satisfactory credit accounts | Account | Yes | Dim_Account | Validate values |
| num_accounts_120d_past_due | Accounts over 120 days past due | Account | Yes | Dim_Account | Validate values |
| num_accounts_30d_past_due | Accounts over 30 days past due | Account | Yes | Dim_Account | Validate values |
| num_active_debit_accounts | Number of active debit accounts | Account | Yes | Dim_Account | Validate values |
| total_debit_limit | Total debit account limit | Account | Yes | Dim_Account | Check outliers |
| num_total_cc_accounts | Total credit card accounts | Account | Yes | Dim_Account | Validate values |
| num_open_cc_accounts | Open credit card accounts | Account | Yes | Dim_Account | Validate values |
| num_cc_carrying_balance | Credit cards carrying outstanding balances | Account | Yes | Dim_Account | Validate values |
| num_mort_accounts | Mortgage accounts owned by the borrower | Account | Yes | Dim_Account | Validate values |

---

# 5. Loan Information

These columns describe the characteristics of the loan issued to the borrower.

| Column Name | Business Meaning | Category | Keep | Star Schema Table | ETL Action |
|--------------|------------------|----------|------|-------------------|------------|
| loan_purpose | Purpose of the loan (Debt Consolidation, Credit Card, Home Improvement, etc.) | Loan | Yes | Dim_Loan | Standardize category values |
| application_type | Indicates whether the application is Individual or Joint | Loan | Yes | Dim_Loan | Validate category values |
| loan_amount | Total amount requested by the borrower | Loan | Yes | Fact_Loan | Validate numeric values and check outliers |
| term | Loan repayment period (36 or 60 months) | Loan | Yes | Dim_Loan | Convert to numeric if required |
| interest_rate | Annual interest rate charged on the loan | Loan | Yes | Fact_Loan | Convert to numeric format |
| grade | Lending Club assigned credit grade | Credit Risk | Yes | Dim_Loan | Standardize values |
| sub_grade | Detailed credit grade assigned to the borrower | Credit Risk | Yes | Dim_Loan | Standardize values |
| issue_month | Month in which the loan was issued | Time | Yes | Dim_Date | Convert to date format |
| loan_status | Current status of the loan (Current, Fully Paid, Charged Off, etc.) | Loan | Yes | Fact_Loan | Standardize values |
| initial_listing_status | Initial listing category assigned by Lending Club | Loan | Yes | Dim_Loan | Validate category values |
| disbursement_method | Method used to disburse the loan amount | Loan | Yes | Dim_Loan | Validate category values |

---

# 6. Payment Information

These columns describe loan repayment and outstanding balances.

| Column Name | Business Meaning | Category | Keep | Star Schema Table | ETL Action |
|--------------|------------------|----------|------|-------------------|------------|
| balance | Remaining outstanding balance | Payment | Yes | Fact_Loan | Validate numeric values |
| paid_total | Total amount repaid by the borrower | Payment | Yes | Fact_Loan | Validate numeric values |
| paid_principal | Portion of repayment applied toward the loan principal | Payment | Yes | Fact_Loan | Validate numeric values |
| paid_interest | Portion of repayment applied toward interest | Payment | Yes | Fact_Loan | Validate numeric values |
| paid_late_fees | Total late fees paid by the borrower | Payment | Yes | Fact_Loan | Validate numeric values |

---

# 7. Star Schema Mapping Summary

The Lending Club dataset will be transformed into a Star Schema during the ETL phase.

## Fact Table

### Fact_Loan

Stores all measurable loan and payment metrics.

**Columns**

- loan_amount
- interest_rate
- installment
- balance
- paid_total
- paid_principal
- paid_interest
- paid_late_fees
- loan_status

---

## Dimension Tables

### Dim_Customer

Stores borrower demographic and employment information.

**Columns**

- emp_title
- emp_length
- annual_income
- verified_income
- annual_income_joint
- verification_income_joint
- homeownership

---

### Dim_Credit_Profile

Stores borrower credit history and credit quality information.

**Columns**

- debt_to_income
- debt_to_income_joint
- delinq_2y
- earliest_credit_line
- inquiries_last_12m
- account_never_delinq_percent
- tax_liens
- public_record_bankrupt

---

### Dim_Account

Stores borrower account and credit utilization information.

**Columns**

- total_credit_lines
- open_credit_lines
- total_credit_limit
- total_credit_utilized
- num_collections_last_12m
- num_historical_failed_to_pay
- current_accounts_delinq
- total_collection_amount_ever
- current_installment_accounts
- accounts_opened_24m
- num_active_debit_accounts
- total_debit_limit
- num_total_cc_accounts
- num_open_cc_accounts
- num_cc_carrying_balance
- num_mort_accounts

---

### Dim_Loan

Stores descriptive information about each loan.

**Columns**

- loan_purpose
- application_type
- term
- grade
- sub_grade
- initial_listing_status
- disbursement_method

---

### Dim_Date

Stores the loan issue date for trend analysis.

**Columns**

- issue_month

---

### Dim_Location

Stores geographical information.

**Columns**

- state

---

# Missing Value Strategy

During the ETL process, missing values will be handled differently depending on the business meaning of each column.

Some missing values represent unavailable information, while others indicate that the field is not applicable for certain loan applications.

| Column Name | Missing Value Strategy | Business Reason |
|--------------|------------------------|-----------------|
| annual_income_joint | Keep missing values | Only applicable for joint loan applications |
| verification_income_joint | Keep missing values | Only applicable for joint loan applications |
| debt_to_income_joint | Keep missing values | Only applicable for joint loan applications |
| months_since_last_delinq | Keep missing values | Borrower may never have had a delinquency |
| months_since_90d_late | Keep missing values | Borrower may never have been 90 days late |
| months_since_last_credit_inquiry | Keep missing values | Borrower may not have had any recent credit inquiry |
| emp_title | Replace missing values with **"Unknown"** | Missing employer information should not remove a valid loan record |
| emp_length | Replace missing values with **"Unknown"** | Missing employment length should not remove a valid loan record |

---

## ETL Principle

Missing values are not automatically considered bad data.

Each missing value is evaluated based on its business meaning before deciding whether to keep, replace, or remove it.

---

# Business Rule Validation Report

After assessing missing values and duplicate records, additional business rule validations were performed to ensure the dataset was logically consistent before beginning data transformation.

Unlike general data quality checks, business rule validation verifies whether the values stored in the dataset follow expected financial and lending rules.

---

## Business Rules Validated

| Business Rule | Validation Purpose | Action if Invalid |
|---------------|--------------------|-------------------|
| Loan Amount > 0 | Ensure every loan has a positive value | Review the affected records |
| Interest Rate > 0 | Confirm every issued loan has a valid interest rate | Review the affected records |
| Installment > 0 | Ensure every loan has a valid monthly installment | Review the affected records |
| Paid Total ≈ Paid Principal + Paid Interest + Paid Late Fees | Verify repayment calculations are internally consistent | Investigate calculation differences |
| Annual Income Validation | Verify borrower income follows business rules for Individual and Joint applications | Apply business rule exception where applicable |

---

## Business Rule Exception

During validation, several records were identified where the **annual_income** value was equal to **0**.

Further investigation showed that these records belonged to **Joint Loan Applications**.

For joint applications, the Lending Club dataset stores the household income in the **annual_income_joint** column instead of the **annual_income** column.

Therefore, these records were determined to be valid and were retained in the dataset.

| Validation Rule | Result | Decision |
|-----------------|--------|----------|
| annual_income = 0 and application_type = "joint" with annual_income_joint populated | Valid business scenario | Keep the records |

---

## Validation Outcome

The business rule validation confirmed that:

- Loan amounts were validated before transformation.
- Interest rates were validated before analysis.
- Installment amounts were validated before reporting.
- Payment fields were checked for internal consistency.
- Joint loan applications were correctly identified and retained.
- No valid business records were removed solely because they failed a generic validation rule.

---

## ETL Principle

Business validation should always consider the meaning of the data rather than relying only on technical validation rules.

Records should only be corrected or removed after confirming that they represent genuine data quality issues instead of valid business scenarios.

---

# 8. ETL Transformations Planned

The Lending Club dataset will undergo a structured ETL process to transform the raw data into a clean, analysis-ready dataset suitable for SQL, Power BI, and business reporting.

| Transformation | Purpose |
|----------------|---------|
| Remove `Unnamed: 0` column | Eliminate the unnecessary index column imported from the CSV file |
| Assess missing values | Identify columns containing missing information before cleaning |
| Apply missing value strategy | Preserve, replace, or retain missing values based on business meaning rather than treating all missing values as errors |
| Remove duplicate records | Ensure that each loan record is unique and prevent duplicate calculations |
| Validate data types | Confirm that numerical, categorical, and date-related columns use appropriate data types |
| Standardize categorical values | Remove leading/trailing spaces and improve consistency across text fields |
| Validate numerical values | Identify unexpected values such as negative loan amounts or invalid interest rates |
| Apply business rule validation | Verify logical consistency, including payment calculations and joint loan income rules |
| Detect potential outliers | Identify unusual numerical observations for further investigation during EDA |
| Create Star Schema tables | Prepare optimized fact and dimension tables for SQL and Power BI |
| Export cleaned datasets | Save validated datasets for loading into the MySQL data warehouse |

---

# Conclusion

The Data Dictionary provides a comprehensive understanding of the Lending Club dataset, including column definitions, data types, business meaning, missing value strategies, and planned ETL transformations.

This document serves as the foundation for the remaining stages of the project, ensuring consistency throughout the analytics pipeline.

The documented dataset will support:

- Python ETL and Data Cleaning
- Exploratory Data Analysis (EDA)
- Star Schema Design
- MySQL Database Implementation
- SQL Reporting Views
- SQL Business Analysis
- Power BI Dashboard Development
- Project Documentation and GitHub Portfolio

---

# Document Scope

This Data Dictionary was prepared before the ETL process to document the structure, business meaning, and planned transformations of the Lending Club Loan dataset.

The document supports the following phases of the project:

- Python ETL
- Data Quality Assessment
- Exploratory Data Analysis (EDA)
- SQL Database Design
- Star Schema Implementation
- SQL Business Analysis
- Power BI Dashboard Development
- Project Documentation
- Technical Interview Preparation


