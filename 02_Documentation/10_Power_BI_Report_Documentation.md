# Power BI Report Documentation

---

# Overview

The Financial Loan Analytics Power BI report was developed to provide an interactive business intelligence solution for analyzing lending operations, borrower behavior, portfolio performance, financial performance, and credit risk.

The report is built on an enterprise data warehouse designed using a Star Schema architecture. SQL reporting views provide business-ready datasets, while Power BI delivers interactive dashboards for business users.

---

# Report Objectives

The report enables stakeholders to:

- Monitor loan portfolio performance.
- Analyze lending trends over time.
- Identify high-risk loan segments.
- Evaluate financial performance.
- Understand borrower demographics.
- Assess borrower credit history.
- Support executive decision-making.

---

# Report Architecture

```
Raw Loan Dataset
        │
        ▼
Python ETL
        │
        ▼
Star Schema Data Warehouse
        │
        ▼
MySQL Database
        │
        ▼
SQL Reporting Views
        │
        ▼
Power BI Data Model
        │
        ▼
Interactive Dashboards
```

---

# Report Pages

| Page | Description |
|------|-------------|
| Project Overview | Project introduction, objectives, architecture, and business scope |
| Executive Dashboard | Executive-level KPIs and business performance |
| Portfolio Dashboard | Portfolio composition and lending distribution |
| Risk Dashboard | Risk monitoring and loan quality analysis |
| Financial Dashboard | Revenue, collections, and profitability analysis |
| Borrower Dashboard | Borrower segmentation and demographic analysis |
| Credit History Dashboard | Credit behavior and historical credit analysis |

---

# Executive Dashboard

## Purpose

Provides senior management with a high-level overview of overall lending performance.

## Key Performance Indicators

- Total Loans
- Total Funded Amount
- Total Received Amount
- Outstanding Balance
- Average Interest Rate
- Average Debt-to-Income Ratio

Each KPI supports Month-over-Month trend analysis using DAX measures.

## Visualizations

- Loan Portfolio by Status
- Monthly Funding Trend
- Loan Purpose Distribution
- State-wise Loan Distribution

## Business Value

Enables executives to quickly monitor business performance and portfolio growth.

---

# Portfolio Dashboard

## Purpose

Provides insights into the composition of the lending portfolio.

## Key Performance Indicators

- Total Portfolio
- Outstanding Portfolio
- Average Loan Size
- Average Installment
- Average Interest Rate
- Average Debt-to-Income Ratio

## Visualizations

- Portfolio by Loan Grade
- Portfolio by Loan Purpose
- Portfolio by State
- Portfolio by Loan Status

## Business Value

Helps portfolio managers understand lending concentration and portfolio distribution.

---

# Risk Dashboard

## Purpose

Monitors credit risk across the lending portfolio.

## Key Performance Indicators

- Risky Loans
- Risky Portfolio
- Risk Ratio
- Default Rate
- Average Interest Rate
- Average Debt-to-Income Ratio

## Visualizations

- Risk Portfolio by Grade
- Risk Portfolio by State
- Loan Status Distribution
- Risk by Loan Purpose

## Business Value

Supports early identification of high-risk lending segments.

---

# Financial Dashboard

## Purpose

Measures financial performance and repayment efficiency.

## Key Performance Indicators

- Total Revenue
- Interest Income
- Principal Received
- Collection Rate
- Revenue Yield
- Outstanding Balance Percentage

## Visualizations

- Revenue Trend
- Interest Income by Grade
- Collection Rate by State
- Revenue by Loan Purpose

## Business Value

Provides financial managers with a complete view of revenue generation and repayment performance.

---

# Borrower Dashboard

## Purpose

Analyzes borrower demographics and financial characteristics.

## Key Performance Indicators

- Total Borrowers
- Average Annual Income
- Average Debt-to-Income Ratio
- Average Interest Rate
- Average Installment
- Total Funded Amount

## Visualizations

- Homeownership Distribution
- Verified Income Analysis
- Application Type Distribution
- Borrower Distribution by State

## Business Value

Supports borrower segmentation and lending strategy.

---

# Credit History Dashboard

## Purpose

Analyzes borrower credit behavior and historical credit performance.

## Key Performance Indicators

- Average Credit Utilization
- Total Credit Limit
- Open Credit Lines
- Delinquent Accounts
- Public Bankruptcies
- Average Credit History Length

## Visualizations

- Credit Utilization by Grade
- Credit Limit Distribution
- Delinquency Analysis
- Credit Inquiry Analysis

## Business Value

Provides detailed insight into borrower credit quality and supports credit risk assessment.

---

# Interactive Features

The report includes the following interactive capabilities:

- Dynamic slicers
- Cross-filtering
- Drill-through analysis
- Dynamic KPI cards
- Interactive tooltips
- Responsive filtering across visuals

---

# Data Model

The report follows a Star Schema design.

## Fact Table

- fact_loan

## Dimension Tables

- dim_date
- dim_loan
- dim_borrower
- dim_state
- dim_purpose
- dim_financial_profile
- dim_credit_history

## SQL Reporting Views

- vw_executive_dashboard
- vw_portfolio_dashboard
- vw_risk_dashboard
- vw_financial_dashboard
- vw_borrower_dashboard
- vw_credit_history_dashboard

---

# Technologies Used

- Python
- Pandas
- NumPy
- MySQL
- SQL
- Star Schema Modeling
- SQL Reporting Views
- Power BI
- DAX
- Power Query

---

# Report Features

- Enterprise Star Schema
- SQL Reporting Layer
- Interactive Dashboards
- Business KPI Cards
- Dynamic Slicers
- Cross-filtering
- Drill-through Analysis
- Executive Reporting
- End-to-End Business Intelligence Solution

---

# Key Business Outcomes

The report enables organizations to:

- Monitor lending performance.
- Improve portfolio management.
- Identify high-risk borrowers.
- Track financial performance.
- Analyze borrower demographics.
- Evaluate historical credit behavior.
- Support data-driven lending decisions.

---

# Conclusion

The Financial Loan Analytics Power BI report transforms raw lending data into an enterprise-grade business intelligence solution. By combining Python ETL, dimensional modeling, SQL reporting views, and interactive Power BI dashboards, the project provides a scalable and reusable analytics platform for executive reporting, portfolio management, financial analysis, borrower segmentation, and credit risk assessment.