# Exploratory Data Validation (EDV)

## Project

Lending Club Loan Analytics

---

# Objective

The objective of Exploratory Data Validation (EDV) is to verify that the cleaned dataset is logically consistent, statistically reasonable, and ready for analytical processing.

Unlike Exploratory Data Analysis (EDA), EDV focuses on validating the quality and reliability of the data before it is loaded into the SQL database and used for dashboard development.

---

# Validation Activities

The following validation activities were performed during the ETL process:

- Numerical Distribution Validation
- Categorical Distribution Validation
- Outlier Detection
- Correlation Validation
- Business Rule Validation
- Data Readiness Assessment

---

# Numerical Distribution Validation

Key numerical variables were reviewed using descriptive statistics to understand their distributions and identify unexpected values.

The following variables were validated:

- Loan Amount
- Annual Income
- Interest Rate
- Monthly Installment
- Remaining Balance
- Total Amount Paid

The distributions confirmed that the financial variables followed expected business patterns.

---

# Categorical Distribution Validation

Categorical variables were reviewed to verify category consistency and identify any unexpected values.

The following business fields were validated:

- Loan Status
- Loan Grade
- Application Type
- Home Ownership

The frequency distributions confirmed that the categorical values were suitable for reporting and dashboard development.

---

# Outlier Validation

Outliers were detected using the Interquartile Range (IQR) method.

The purpose of this validation was to identify unusually high or low observations that may require further investigation.

## Loan Amount

Potential outliers were detected within the Loan Amount variable.

These records were reviewed and retained because high-value loans are expected in a lending portfolio and represent valid business transactions.

## Annual Income

Potential outliers were also detected within the Annual Income variable.

These observations represent borrowers with higher reported incomes rather than data quality issues.

Therefore, no annual income records were removed.

## Conclusion

The identified outliers represent genuine borrower characteristics rather than incorrect data.

No records were removed based solely on the presence of outliers.

---

# Correlation Validation

Correlation analysis was performed on key numerical variables, including:

- Loan Amount
- Annual Income
- Interest Rate
- Monthly Installment
- Remaining Balance
- Total Amount Paid

The analysis confirmed that the relationships between the variables were consistent with expected financial behavior.

---

# Business Rule Validation

Several business rules were validated before loading the dataset into SQL.

## Business Rules Checked

| Business Rule | Validation Purpose |
|---------------|--------------------|
| Loan Amount > 0 | Verify valid loan values |
| Interest Rate > 0 | Ensure valid lending rates |
| Installment > 0 | Verify monthly repayment values |
| Paid Total ≈ Paid Principal + Paid Interest + Paid Late Fees | Validate repayment calculations |
| Annual Income Validation | Validate borrower income based on application type |

---

## Joint Loan Validation

Several records contained an annual income value of zero.

These records were investigated individually.

It was confirmed that they belonged to Joint Loan Applications, where the combined household income is stored in the `annual_income_joint` field.

Therefore, these records were considered valid and retained.

---

# Data Readiness Assessment

The cleaned dataset successfully passed all validation stages.

The dataset is considered ready for:

- Star Schema Design
- SQL Database Loading
- SQL Business Analysis
- Power BI Dashboard Development

---

# Conclusion

The Exploratory Data Validation process confirmed that the dataset is internally consistent and suitable for analytical processing.

Potential outliers, business rule exceptions, and financial relationships were reviewed before moving to database design.

This validation improves confidence in the accuracy and reliability of the subsequent SQL analysis and Power BI dashboards.