# SQL Reporting Views

---

# Overview

The reporting layer was developed to bridge the gap between the dimensional data warehouse and the Power BI dashboards.

Instead of connecting Power BI directly to the fact table, dedicated SQL reporting views were created to provide business-ready datasets. Each reporting view contains pre-aggregated metrics, descriptive business attributes, and KPI calculations required for a specific dashboard.

This approach reduces Power BI complexity, improves report performance, simplifies DAX development, and provides a reusable reporting layer for future analytical solutions.

---

# Reporting Architecture

```
Raw Dataset
      │
      ▼
Python ETL
      │
      ▼
Star Schema Data Warehouse
      │
      ▼
SQL Reporting Views
      │
      ▼
Power BI Dashboards
```

---

# Why Reporting Views?

The reporting views were created to achieve the following objectives:

- Simplify Power BI data modeling.
- Reduce repetitive calculations.
- Improve report performance.
- Centralize business logic inside SQL.
- Provide reusable datasets for multiple dashboards.
- Enable scalable enterprise reporting.

---

# Reporting Views Developed

| View | Dashboard |
|-------|-----------|
| vw_executive_dashboard | Executive Dashboard |
| vw_portfolio_dashboard | Portfolio Dashboard |
| vw_risk_dashboard | Risk Dashboard |
| vw_financial_dashboard | Financial Dashboard |
| vw_borrower_dashboard | Borrower Dashboard |
| vw_credit_history_dashboard | Credit History Dashboard |

---

# 1. Executive Dashboard View

## Purpose

Provides a high-level business overview of the lending portfolio for executives and senior management.

## Business Metrics

- Total Loans
- Total Funded Amount
- Total Received Amount
- Outstanding Balance
- Average Interest Rate
- Average Debt-to-Income Ratio
- Principal Received
- Interest Received
- Late Fee Received
- Current Portfolio
- Fully Paid Portfolio
- Risky Portfolio

## Business Dimensions

- Year
- Quarter
- Month

## Business Value

This view enables executives to monitor lending performance, portfolio growth, repayment trends, and overall business health from a single reporting layer.

---

# 2. Portfolio Dashboard View

## Purpose

Provides detailed insights into portfolio composition and loan distribution.

## Business Metrics

- Total Loans
- Total Funded Amount
- Outstanding Balance
- Average Loan Size
- Average Installment
- Average Interest Rate
- Average Debt-to-Income Ratio

## Business Dimensions

- State
- Loan Purpose
- Grade
- Sub Grade
- Loan Status
- Term
- Date

## Business Value

Supports portfolio managers in analyzing lending concentration across different states, loan purposes, grades, and loan terms.

---

# 3. Risk Dashboard View

## Purpose

Monitors portfolio risk and loan quality.

## Business Metrics

- Total Loans
- Total Funded Amount
- Outstanding Balance
- Risky Loans
- Risky Portfolio
- Average Interest Rate
- Average Debt-to-Income Ratio

## Business Dimensions

- Loan Status
- Grade
- Sub Grade
- State
- Loan Purpose
- Homeownership
- Verified Income
- Application Type

## Business Value

Helps risk managers identify high-risk lending segments and monitor portfolio quality.

---

# 4. Financial Dashboard View

## Purpose

Measures financial performance of the lending portfolio.

## Business Metrics

- Total Revenue
- Interest Income
- Principal Received
- Late Fee Income
- Collection Rate
- Revenue Yield
- Outstanding Balance Percentage

## Business Dimensions

- Grade
- Loan Status
- State
- Loan Purpose
- Term
- Date

## Business Value

Provides financial managers with visibility into profitability, collections, revenue generation, and portfolio returns.

---

# 5. Borrower Dashboard View

## Purpose

Analyzes borrower demographics and financial characteristics.

## Business Metrics

- Total Loans
- Total Funded Amount
- Outstanding Balance
- Average Interest Rate
- Average Installment
- Average Debt-to-Income Ratio

## Business Dimensions

- Homeownership
- Verified Income
- Application Type
- State
- Annual Income
- Debt-to-Income Ratio

## Business Value

Supports borrower segmentation and demographic analysis for lending decisions.

---

# 6. Credit History Dashboard View

## Purpose

Provides deep insights into borrower credit behavior and historical credit performance.

## Business Metrics

- Total Loans
- Total Funded Amount
- Outstanding Balance
- Total Received Amount
- Average Interest Rate
- Average Debt-to-Income Ratio

## Business Dimensions

- Credit Lines
- Credit Utilization
- Delinquencies
- Credit Inquiries
- Collections
- Bankruptcies
- Public Records
- Tax Liens
- Account Status

## Business Value

Enables detailed credit risk assessment and supports better lending decisions.

---

# Power BI Integration

Each reporting view serves as the primary data source for its corresponding Power BI dashboard.

The reporting views were imported into Power BI and connected with shared dimension tables using a star schema model. This design enables:

- Consistent filtering across dashboards.
- Simplified DAX measures.
- Efficient slicer interactions.
- Faster report performance.
- Centralized business calculations.

---

# Reporting Layer Benefits

The SQL reporting layer provides several advantages:

- Centralized business logic.
- Reduced Power BI complexity.
- Improved dashboard performance.
- Easier maintenance.
- Reusable datasets.
- Enterprise reporting architecture.
- Simplified KPI calculations.
- Scalable solution for future dashboards.

---

# Conclusion

The SQL reporting layer transforms the dimensional warehouse into business-ready analytical datasets. By separating data storage from reporting logic, the solution follows enterprise Business Intelligence best practices and provides a scalable foundation for interactive Power BI dashboards across executive, portfolio, risk, financial, borrower, and credit history analytics.