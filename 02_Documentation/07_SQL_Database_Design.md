# SQL Database Design

## Objective

The objective of this phase is to implement the dimensional data model created during the Python ETL process into a MySQL data warehouse.

The SQL data warehouse provides a centralized repository for storing cleaned, validated, and structured loan data. It supports efficient querying, analytical reporting, and seamless integration with Power BI.

---

# Database Name

financial_loan_warehouse

---

# Database Type

- Relational Database Management System (RDBMS)
- MySQL 8.0

---

# Data Warehouse Architecture

The warehouse follows a Kimball Star Schema consisting of:

- 1 Fact Table
- 7 Dimension Tables

Fact Table:

- fact_loan

Dimension Tables:

- dim_state
- dim_purpose
- dim_borrower
- dim_loan
- dim_financial_profile
- dim_credit_history
- dim_date

---

# Design Principles

The database was designed using the following principles:

- Dimensional modeling
- Surrogate keys
- Primary key constraints
- Foreign key relationships
- Referential integrity
- Optimized analytical querying
- Power BI compatibility

---

# Expected Outcome

The completed SQL warehouse will provide a scalable and maintainable analytical database for reporting, dashboarding, and business intelligence.

---

# SQL Schema Specification

## Overview

The Financial Loan Analytics data warehouse consists of one fact table and seven dimension tables. Before creating the database tables, each column is assigned an appropriate SQL data type based on its business meaning, expected values, and storage efficiency.

---

# 1. fact_loan

| Column | SQL Data Type | Constraint |
|---------|---------------|------------|
| loan_key | INT | PRIMARY KEY AUTO_INCREMENT |
| borrower_key | INT | NOT NULL |
| loan_detail_key | INT | NOT NULL |
| purpose_key | INT | NOT NULL |
| state_key | INT | NOT NULL |
| financial_profile_key | INT | NOT NULL |
| credit_history_key | INT | NOT NULL |
| date_key | INT | NOT NULL |
| loan_amount | DECIMAL(12,2) | NOT NULL |
| installment | DECIMAL(10,2) | NOT NULL |
| balance | DECIMAL(12,2) | NOT NULL |
| paid_total | DECIMAL(12,2) | NOT NULL |
| paid_principal | DECIMAL(12,2) | NOT NULL |
| paid_interest | DECIMAL(12,2) | NOT NULL |
| paid_late_fees | DECIMAL(10,2) | NOT NULL |

---

# 2. dim_state

| Column | SQL Data Type | Constraint |
|---------|---------------|------------|
| state_key | INT | PRIMARY KEY |
| state | CHAR(2) | NOT NULL |

---

# 3. dim_purpose

| Column | SQL Data Type | Constraint |
|---------|---------------|------------|
| purpose_key | INT | PRIMARY KEY |
| loan_purpose | VARCHAR(50) | NOT NULL |

---

# 4. dim_borrower

| Column | SQL Data Type | Constraint |
|---------|---------------|------------|
| borrower_key | INT | PRIMARY KEY |
| homeownership | VARCHAR(20) | NOT NULL |
| verified_income | VARCHAR(25) | NOT NULL |
| application_type | VARCHAR(20) | NOT NULL |

---

# 5. dim_loan

| Column | SQL Data Type | Constraint |
|---------|---------------|------------|
| loan_detail_key | INT | PRIMARY KEY |
| term | SMALLINT | NOT NULL |
| interest_rate | DECIMAL(5,2) | NOT NULL |
| grade | CHAR(1) | NOT NULL |
| sub_grade | CHAR(2) | NOT NULL |
| loan_status | VARCHAR(30) | NOT NULL |
| initial_listing_status | VARCHAR(20) | NOT NULL |
| disbursement_method | VARCHAR(20) | NOT NULL |

---

# 6. dim_financial_profile

| Column | SQL Data Type | Constraint |
|---------|---------------|------------|
| financial_profile_key | INT | PRIMARY KEY |
| annual_income | DECIMAL(15,2) | NOT NULL |
| annual_income_joint | DECIMAL(15,2) | NULL |
| debt_to_income | DECIMAL(6,2) | NULL |
| debt_to_income_joint | DECIMAL(6,2) | NULL |
| verification_income_joint | VARCHAR(25) | NULL |

---

# 7. dim_credit_history

| Column | SQL Data Type | Constraint |
|---------|---------------|------------|
| credit_history_key | INT | PRIMARY KEY |
| earliest_credit_line | YEAR | NOT NULL |
| delinq_2y | TINYINT | NOT NULL |
| months_since_last_delinq | SMALLINT | NULL |
| inquiries_last_12m | TINYINT | NOT NULL |
| total_credit_lines | SMALLINT | NOT NULL |
| open_credit_lines | SMALLINT | NOT NULL |
| total_credit_limit | DECIMAL(15,2) | NOT NULL |
| total_credit_utilized | DECIMAL(15,2) | NOT NULL |
| num_collections_last_12m | TINYINT | NOT NULL |
| num_historical_failed_to_pay | SMALLINT | NOT NULL |
| months_since_90d_late | SMALLINT | NULL |
| current_accounts_delinq | TINYINT | NOT NULL |
| total_collection_amount_ever | DECIMAL(15,2) | NOT NULL |
| current_installment_accounts | SMALLINT | NOT NULL |
| accounts_opened_24m | SMALLINT | NOT NULL |
| months_since_last_credit_inquiry | SMALLINT | NULL |
| num_satisfactory_accounts | SMALLINT | NOT NULL |
| num_accounts_120d_past_due | SMALLINT | NOT NULL |
| num_accounts_30d_past_due | SMALLINT | NOT NULL |
| num_active_debit_accounts | SMALLINT | NOT NULL |
| total_debit_limit | DECIMAL(15,2) | NOT NULL |
| num_total_cc_accounts | SMALLINT | NOT NULL |
| num_open_cc_accounts | SMALLINT | NOT NULL |
| num_cc_carrying_balance | SMALLINT | NOT NULL |
| num_mort_accounts | SMALLINT | NOT NULL |
| account_never_delinq_percent | DECIMAL(5,2) | NOT NULL |
| tax_liens | TINYINT | NOT NULL |
| public_record_bankrupt | TINYINT | NOT NULL |

---

# 8. dim_date

| Column | SQL Data Type | Constraint |
|---------|---------------|------------|
| date_key | INT | PRIMARY KEY |
| issue_month | DATE | NOT NULL |
| issue_year | YEAR | NOT NULL |
| month_number | TINYINT | NOT NULL |
| month_name | VARCHAR(15) | NOT NULL |
| quarter | TINYINT | NOT NULL |

---

# SQL Design Decisions

The following design decisions were adopted while designing the warehouse:

- Integer surrogate keys are used for all dimensions and the fact table.
- Monetary values are stored using `DECIMAL` to avoid floating-point precision errors.
- Small integer types (`TINYINT`, `SMALLINT`) are used where possible to reduce storage.
- `YEAR` is used for calendar year and earliest credit line because only the year is required.
- `DATE` is used for `issue_month` after converting the original text values during the Python ETL process.
- Nullable columns are allowed only where missing values are valid according to business rules (for example, joint applicant information and delinquency history).

---

# Creating Dimension Tables

## Objective

The dimension tables were created before the fact table to follow dimensional modeling best practices. Each table stores descriptive business attributes and uses a surrogate primary key.

## Dimension Tables Created

| Table | Purpose |
|--------|---------|
| dim_state | Stores borrower state information |
| dim_purpose | Stores loan purpose categories |
| dim_borrower | Stores borrower application details |
| dim_loan | Stores descriptive loan characteristics |
| dim_financial_profile | Stores borrower financial information |
| dim_credit_history | Stores borrower credit history metrics |
| dim_date | Stores calendar attributes derived from the loan issue date |

## Design Principles

- Integer surrogate keys are used as primary keys.
- Business attributes are stored in dimension tables.
- Appropriate SQL data types were selected to optimize storage and query performance.
- NOT NULL constraints are applied where business rules require mandatory values.
- These tables form the descriptive layer of the star schema and will be referenced by the fact table through foreign keys.

---

# Creating the Fact Table

## Objective

The `fact_loan` table serves as the central table in the star schema. It stores all measurable loan metrics and connects each loan record to the corresponding dimension tables through foreign keys.

## Measures Stored

- Loan Amount
- Monthly Installment
- Outstanding Balance
- Total Amount Paid
- Principal Repaid
- Interest Earned
- Late Fees Paid

## Foreign Key Relationships

| Foreign Key | References |
|--------------|------------|
| borrower_key | dim_borrower |
| loan_detail_key | dim_loan |
| purpose_key | dim_purpose |
| state_key | dim_state |
| financial_profile_key | dim_financial_profile |
| credit_history_key | dim_credit_history |
| date_key | dim_date |

## Design Principles

- The fact table stores only measurable business metrics.
- All descriptive attributes are maintained in dimension tables.
- Foreign key constraints enforce referential integrity.
- Monetary values are stored using the `DECIMAL` data type to ensure financial precision.
- The design follows Kimball's dimensional modeling methodology and supports efficient analytical queries in SQL and Power BI.

---

# SQL Data Loading

## Objective

The star schema tables were populated using MySQL's `LOAD DATA INFILE` command. This method provides high-performance bulk loading of CSV files while preserving the designed relationships between the fact and dimension tables.

## Loading Order

To maintain referential integrity, the tables were loaded in the following sequence:

1. dim_state
2. dim_purpose
3. dim_borrower
4. dim_loan
5. dim_financial_profile
6. dim_credit_history
7. dim_date
8. fact_loan

Loading the dimension tables before the fact table ensures that all foreign key references exist when the fact table is imported.

## Verification

After loading, row counts for all tables were compared with the Python ETL outputs to confirm successful data transfer.