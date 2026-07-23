# Star Schema Design

## Project

Financial Loan Analytics

---

# Objective

The objective of this phase is to transform the raw transactional loan dataset into a professional dimensional data model using the Kimball Star Schema methodology.

The star schema improves:

- Query performance
- Data consistency
- Dashboard development
- Scalability
- Reporting efficiency
- Maintainability

The final model serves as the foundation for SQL analytics and Power BI reporting.

---

# Why Star Schema?

The original dataset consists of a single flat table containing borrower details, loan information, payment metrics, credit history, and geographical data.

Although suitable for exploratory analysis, a flat table creates several challenges:

- High data redundancy
- Repeated borrower information
- Slower analytical queries
- Difficult report maintenance
- Poor scalability for enterprise reporting

To address these issues, the dataset was transformed into a dimensional model consisting of one fact table and multiple dimension tables.

---

# Star Schema Architecture

```
                    dim_state
                        |
                        |
                        |
dim_purpose ---- fact_loan ---- dim_loan
                        |
                        |
                dim_borrower
                        |
                        |
         dim_financial_profile
                        |
                        |
          dim_credit_history
                        |
                        |
                   dim_date
```

The central fact table stores loan transaction measures, while surrounding dimension tables contain descriptive business attributes.

---

# Fact Table

## fact_loan

The fact table stores measurable business metrics and foreign keys linking each loan record to its corresponding dimensions.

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

## 1. dim_borrower

### Purpose

Stores borrower demographic and application characteristics.

### Columns

- borrower_key
- homeownership
- verified_income
- application_type

---

## 2. dim_loan

### Purpose

Stores descriptive loan characteristics.

### Columns

- loan_detail_key
- term
- interest_rate
- grade
- sub_grade
- loan_status
- initial_listing_status
- disbursement_method

---

## 3. dim_purpose

### Purpose

Stores loan purpose categories.

### Columns

- purpose_key
- loan_purpose

---

## 4. dim_state

### Purpose

Stores borrower geographical information.

### Columns

- state_key
- state

---

## 5. dim_financial_profile

### Purpose

Stores borrower financial information.

### Columns

- financial_profile_key
- annual_income
- annual_income_joint
- debt_to_income
- debt_to_income_joint
- verification_income_joint

---

## 6. dim_credit_history

### Purpose

Stores borrower credit profile and historical credit behaviour.

### Columns

- credit_history_key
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

## 7. dim_date

### Purpose

Stores calendar attributes derived from the loan issue month.

### Columns

- date_key
- issue_month
- issue_year
- month_number
- month_name
- quarter

---

# Excluded Columns

The following columns were intentionally excluded from the dimensional model.

| Column | Reason |
|---------|--------|
| Unnamed: 0 | Index column generated during dataset export |
| emp_title | High-cardinality free-text field with limited analytical value |
| emp_length | Excluded from project scope |

---

# ETL Design Process

The dimensional model was created using Python.

The ETL workflow followed these steps:

1. Load cleaned loan dataset.
2. Identify business entities.
3. Separate descriptive attributes into dimensions.
4. Remove duplicate dimension records.
5. Generate surrogate keys.
6. Build the fact table using foreign keys.
7. Validate row counts.
8. Validate primary keys.
9. Validate foreign keys.
10. Export all tables as CSV files.

---

# Final Data Warehouse Structure

| Table | Type |
|--------|------|
| fact_loan | Fact Table |
| dim_borrower | Dimension |
| dim_loan | Dimension |
| dim_purpose | Dimension |
| dim_state | Dimension |
| dim_financial_profile | Dimension |
| dim_credit_history | Dimension |
| dim_date | Dimension |

---

# Benefits of the Star Schema

The dimensional model provides several business and technical advantages:

- Eliminates redundant data
- Simplifies reporting
- Improves SQL query performance
- Supports scalable Power BI dashboards
- Enables efficient filtering using dimensions
- Improves maintainability
- Follows industry-standard Kimball dimensional modeling practices

---

# Validation Summary

The completed star schema was validated through a comprehensive quality assurance process.

Validation checks included:

- Row count validation
- Primary key uniqueness
- Foreign key validation
- Referential integrity verification
- Measure validation
- Missing key validation

All validation checks passed successfully.

---

# Conclusion

The Financial Loan Analytics dataset was successfully transformed from a flat transactional dataset into a professional star schema consisting of one fact table and seven dimension tables.

This dimensional model serves as the foundation for the SQL Data Warehouse, Power BI semantic model, and interactive business dashboards developed in subsequent phases of the project.