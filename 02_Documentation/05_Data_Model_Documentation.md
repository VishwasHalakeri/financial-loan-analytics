# Data Model Documentation

---

# Overview

The Financial Loan Analytics project is built using a dimensional data warehouse implemented in MySQL.

The data model follows a **Star Schema Architecture**, where a centralized fact table stores measurable loan transactions and surrounding dimension tables store descriptive business attributes.

This design improves query performance, simplifies reporting, and provides an optimized analytical model for SQL reporting views and Power BI dashboards.

---

# Database Name

financial_loan_analytics

---

# Database Design

The database follows a **Star Schema** consisting of one fact table and seven dimension tables.

The **fact_loan** table stores all quantitative loan measures, while dimension tables provide descriptive information about borrowers, loans, financial profiles, credit history, loan purposes, states, and dates.

This dimensional design minimizes query complexity, improves analytical performance, and supports scalable business intelligence reporting.

---

# Database Summary

| Category | Count |
|----------|------:|
| Total Tables | 8 |
| Fact Tables | 1 |
| Dimension Tables | 7 |
| SQL Reporting Views | 6 |
| Relationships | 7 |

---

# Project Workflow

Raw Loan Dataset

↓

Python Data Cleaning

↓

Python ETL

↓

Star Schema Data Warehouse

↓

MySQL Database

↓

SQL Reporting Views

↓

Power BI Dashboards

↓

Business Insights

---

# Database Tables

# fact_loan

## Purpose

Stores measurable loan transaction data and connects all business dimensions.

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

### Business Use

Acts as the central analytical table used for all portfolio, risk, financial, borrower, and credit history reporting.

---

# dim_borrower

## Purpose

Stores borrower demographic and application information.

### Primary Key

- borrower_key

### Important Columns

- homeownership
- verified_income
- application_type

### Business Use

Used for borrower segmentation, demographic analysis, and lending behavior analysis.

---

# dim_loan

## Purpose

Stores descriptive loan characteristics.

### Primary Key

- loan_detail_key

### Important Columns

- term
- interest_rate
- grade
- sub_grade
- loan_status
- initial_listing_status
- disbursement_method

### Business Use

Used for loan portfolio analysis, loan grading, risk analysis, and financial reporting.

---

# dim_purpose

## Purpose

Stores standardized loan purpose categories.

### Primary Key

- purpose_key

### Important Columns

- loan_purpose

### Business Use

Used to analyze lending distribution by loan purpose.

---

# dim_state

## Purpose

Stores borrower geographic information.

### Primary Key

- state_key

### Important Columns

- state

### Business Use

Supports regional lending analysis and state-level reporting.

---

# dim_financial_profile

## Purpose

Stores borrower financial information.

### Primary Key

- financial_profile_key

### Important Columns

- annual_income
- annual_income_joint
- debt_to_income
- debt_to_income_joint
- verification_income_joint

### Business Use

Supports financial profiling, affordability analysis, and borrower segmentation.

---

# dim_credit_history

## Purpose

Stores borrower historical credit behavior.

### Primary Key

- credit_history_key

### Important Columns

- earliest_credit_line
- total_credit_limit
- total_credit_utilized
- total_credit_lines
- open_credit_lines
- delinq_2y
- inquiries_last_12m
- public_record_bankrupt
- tax_liens
- account_never_delinq_percent

### Business Use

Used for credit risk assessment and borrower credit profile analysis.

---

# dim_date

## Purpose

Stores calendar information derived from the loan issue date.

### Primary Key

- date_key

### Important Columns

- issue_year
- issue_month
- month_number
- month_name
- quarter

### Business Use

Supports Year-over-Year, Quarter-over-Quarter, and Month-over-Month trend analysis.

---

# Table Relationships

## fact_loan

Acts as the central fact table.

Connected To

- dim_borrower
- dim_loan
- dim_purpose
- dim_state
- dim_financial_profile
- dim_credit_history
- dim_date

Purpose

Stores all measurable loan metrics while connecting every business dimension through surrogate keys.

---

## dim_borrower

Relationship

dim_borrower (1) → (Many) fact_loan

Purpose

Provides borrower demographic attributes.

---

## dim_loan

Relationship

dim_loan (1) → (Many) fact_loan

Purpose

Provides loan descriptive attributes.

---

## dim_purpose

Relationship

dim_purpose (1) → (Many) fact_loan

Purpose

Provides loan purpose categories.

---

## dim_state

Relationship

dim_state (1) → (Many) fact_loan

Purpose

Provides geographical information.

---

## dim_financial_profile

Relationship

dim_financial_profile (1) → (Many) fact_loan

Purpose

Provides borrower financial characteristics.

---

## dim_credit_history

Relationship

dim_credit_history (1) → (Many) fact_loan

Purpose

Provides borrower credit history information.

---

## dim_date

Relationship

dim_date (1) → (Many) fact_loan

Purpose

Provides calendar attributes for time-based analysis.

---

# Relationship Summary

| Parent Table | Child Table | Relationship |
|--------------|------------|--------------|
| dim_borrower | fact_loan | One-to-Many |
| dim_loan | fact_loan | One-to-Many |
| dim_purpose | fact_loan | One-to-Many |
| dim_state | fact_loan | One-to-Many |
| dim_financial_profile | fact_loan | One-to-Many |
| dim_credit_history | fact_loan | One-to-Many |
| dim_date | fact_loan | One-to-Many |

---

# Entity Relationship Diagram

The following ER Diagram illustrates the relationships between the fact table and dimension tables.

![ER Diagram]("C:/Users/ASHOK/Desktop/Data Analyst/Project Documentation/Financial Loan Analytics/06_Images/09_ER_Diagram.png")

---

# Data Model Explanation

The **fact_loan** table serves as the central transactional table and stores all measurable loan metrics.

Each loan record is connected to seven dimension tables using surrogate keys, allowing analysts to slice and aggregate loan performance by borrower characteristics, loan attributes, financial profile, credit history, geography, loan purpose, and time.

This dimensional model provides a scalable foundation for SQL reporting views and interactive Power BI dashboards while maintaining excellent analytical performance.

---