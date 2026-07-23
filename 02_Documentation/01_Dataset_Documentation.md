# Dataset Documentation

---

# Overview

The Financial Loan Analytics project uses a publicly available loan dataset containing borrower demographics, loan characteristics, financial information, payment details, and historical credit records.

The dataset was transformed into an enterprise-ready dimensional data warehouse through a Python ETL pipeline before being analyzed using SQL and Power BI.

---

# Dataset Information

| Attribute | Details |
|-----------|----------|
| Project | Financial Loan Analytics |
| Domain | Banking & Financial Services |
| Dataset Type | Lending / Consumer Loan Dataset |
| Storage Format | CSV |
| Data Warehouse | MySQL |
| Data Model | Star Schema |
| Visualization Tool | Power BI |

---

# Business Objective

The primary objective of the dataset is to support lending analytics by enabling business users to:

- Monitor loan portfolio performance.
- Analyze borrower demographics.
- Evaluate portfolio risk.
- Measure financial performance.
- Assess borrower credit history.
- Support executive decision-making through interactive dashboards.

---

# Dataset Features

The dataset includes information from multiple business domains.

## Borrower Information

- Homeownership
- Income Verification
- Application Type

---

## Loan Information

- Loan Amount
- Interest Rate
- Loan Grade
- Sub Grade
- Loan Status
- Loan Term
- Installment
- Disbursement Method

---

## Financial Information

- Annual Income
- Joint Annual Income
- Debt-to-Income Ratio
- Joint Debt-to-Income Ratio

---

## Payment Information

- Principal Paid
- Interest Paid
- Late Fees
- Outstanding Balance
- Total Payment Received

---

## Credit History

- Credit Utilization
- Credit Limit
- Open Credit Lines
- Delinquencies
- Collections
- Credit Inquiries
- Public Bankruptcies
- Tax Liens

---

## Geographic Information

- State

---

## Time Information

- Loan Issue Month
- Loan Issue Year
- Quarter

---

# Dataset Preparation

Before loading the data into MySQL, the dataset underwent a complete ETL process using Python.

The ETL pipeline included:

1. Loading the raw dataset.
2. Data quality assessment.
3. Handling missing values.
4. Removing duplicate records.
5. Correcting data types.
6. Creating dimension tables.
7. Creating the fact table.
8. Generating surrogate keys.
9. Validating primary keys.
10. Validating foreign keys.
11. Exporting the transformed tables as CSV files.

---

# Dataset Structure

After the ETL process, the dataset was transformed into a star schema consisting of one fact table and seven dimension tables.

| Table | Type |
|--------|------|
| fact_loan | Fact Table |
| dim_date | Dimension |
| dim_loan | Dimension |
| dim_borrower | Dimension |
| dim_state | Dimension |
| dim_purpose | Dimension |
| dim_financial_profile | Dimension |
| dim_credit_history | Dimension |

---

# Fact Table

## fact_loan

The fact table stores measurable loan transaction metrics and connects all business dimensions through surrogate keys.

### Primary Key

- loan_key

### Foreign Keys

- borrower_key
- loan_detail_key
- purpose_key
- state_key
- financial_profile_key
- credit_history_key
- date_key

### Measures

- loan_amount
- installment
- balance
- paid_total
- paid_principal
- paid_interest
- paid_late_fees

---

# Dimension Tables

## dim_borrower

Stores borrower demographic information.

### Attributes

- homeownership
- verified_income
- application_type

---

## dim_loan

Stores descriptive loan information.

### Attributes

- term
- interest_rate
- grade
- sub_grade
- loan_status
- initial_listing_status
- disbursement_method

---

## dim_purpose

Stores loan purpose categories.

### Attributes

- loan_purpose

---

## dim_state

Stores borrower geographic information.

### Attributes

- state

---

## dim_financial_profile

Stores borrower financial profile.

### Attributes

- annual_income
- annual_income_joint
- debt_to_income
- debt_to_income_joint
- verification_income_joint

---

## dim_credit_history

Stores historical borrower credit information.

### Attributes

- earliest_credit_line
- delinq_2y
- months_since_last_delinq
- inquiries_last_12m
- total_credit_lines
- open_credit_lines
- total_credit_limit
- total_credit_utilized
- num_collections_last_12m
- num_historical_failed_to_pay
- months_since_90d_late
- current_accounts_delinq
- total_collection_amount_ever
- current_installment_accounts
- accounts_opened_24m
- months_since_last_credit_inquiry
- num_satisfactory_accounts
- num_accounts_120d_past_due
- num_accounts_30d_past_due
- num_active_debit_accounts
- total_debit_limit
- num_total_cc_accounts
- num_open_cc_accounts
- num_cc_carrying_balance
- num_mort_accounts
- account_never_delinq_percent
- tax_liens
- public_record_bankrupt

---

## dim_date

Stores calendar information derived from the loan issue date.

### Attributes

- issue_month
- issue_year
- month_number
- month_name
- quarter

---

# Data Quality

Several data quality checks were performed during the ETL process.

## Validation Checks

- Missing value assessment
- Duplicate record detection
- Data type validation
- Primary key validation
- Foreign key validation
- Referential integrity validation

These validations ensured that the analytical dataset was complete, consistent, and ready for reporting.

---

# Excluded Columns

The following columns were intentionally excluded during data modeling.

| Column | Reason |
|---------|--------|
| Unnamed: 0 | Automatically generated index column |
| emp_title | High-cardinality free-text attribute |
| emp_length | Excluded from project scope |

---

# Dataset Usage

The transformed dataset supports multiple business functions.

- Executive Analytics
- Portfolio Analytics
- Risk Analytics
- Financial Analytics
- Borrower Analytics
- Credit History Analytics

The dataset also serves as the foundation for SQL reporting views and interactive Power BI dashboards.

---

# Conclusion

The Financial Loan Analytics dataset was transformed from raw transactional data into an enterprise-ready analytical model using Python ETL, dimensional modeling, and MySQL. The resulting star schema provides a scalable, high-performance foundation for business analytics, SQL reporting, and interactive Power BI dashboards.