# Financial Loan Analytics

An end-to-end Business Intelligence project that transforms raw loan data into an enterprise-grade analytics solution using Python, MySQL, SQL, Star Schema Data Warehouse, and Power BI.

This project demonstrates the complete data analytics lifecycle—from data cleaning and ETL to dimensional modeling, business analytics, SQL reporting views, and interactive dashboards.

---

# Project Overview

Financial institutions generate massive amounts of loan data every day. Without a structured analytical system, it becomes difficult to monitor portfolio performance, identify risky borrowers, evaluate financial performance, and make data-driven lending decisions.

This project addresses these challenges by building a complete analytical solution that enables business users to monitor lending performance through interactive Power BI dashboards backed by an optimized SQL reporting layer.

---

# Business Objectives

- Analyze overall loan portfolio performance.
- Monitor portfolio growth and outstanding balances.
- Identify high-risk loan segments.
- Evaluate financial performance and revenue generation.
- Analyze borrower demographics and financial profiles.
- Assess borrower credit history and repayment behavior.
- Support executive decision-making through interactive dashboards.

---

# Project Architecture

```
Raw Loan Dataset
        │
        ▼
Python Data Cleaning
        │
        ▼
Python ETL
        │
        ▼
Python EDA
        │
        ▼
Star Schema Data Warehouse
        │
        ▼
MySQL Database
        │
        ▼
SQL Business Analytics
        │
        ▼
SQL Reporting Views
        │
        ▼
Power BI Dashboards
        │
        ▼
Business Insights
```

---

# Technology Stack

| Category | Tools |
|-----------|------|
| Programming | Python |
| Data Processing | Pandas, NumPy |
| Database | MySQL |
| SQL | MySQL SQL |
| Data Warehouse | Star Schema |
| Reporting | SQL Views |
| Visualization | Power BI |
| Data Modeling | Power BI Model |
| Calculations | DAX |
| Version Control | Git & GitHub |

---

# Project Workflow

1. Collected the raw loan dataset.
2. Performed data cleaning and preprocessing using Python.
3. Conducted data quality validation.
4. Performed exploratory data analysis using Python.
5. Built a Star Schema Data Warehouse.
6. Loaded transformed data into MySQL.
7. Solved business problems using SQL.
8. Created optimized SQL Reporting Views.
9. Developed an enterprise Power BI data model.
10. Built six interactive dashboards.
11. Generated actionable business insights.

---

# Star Schema

The project follows a dimensional data warehouse architecture.

## Fact Table

- fact_loan

## Dimension Tables

- dim_borrower
- dim_loan
- dim_purpose
- dim_state
- dim_financial_profile
- dim_credit_history
- dim_date

---

# SQL Reporting Views

The reporting layer consists of six optimized SQL views designed specifically for Power BI.

- vw_executive_dashboard
- vw_portfolio_dashboard
- vw_risk_dashboard
- vw_financial_dashboard
- vw_borrower_dashboard
- vw_credit_history_dashboard

These views centralize business logic, reduce Power BI complexity, improve report performance, and provide reusable analytical datasets.

---

# Power BI Dashboards

## Executive Dashboard

Provides executive-level KPIs and lending performance monitoring.

### KPIs

- Total Loans
- Total Funded Amount
- Total Received Amount
- Outstanding Balance
- Average Interest Rate
- Average Debt-to-Income Ratio

---

## Portfolio Dashboard

Analyzes portfolio composition and lending distribution.

### KPIs

- Total Portfolio
- Outstanding Portfolio
- Average Loan Size
- Average Installment
- Average Interest Rate
- Average Debt-to-Income Ratio

---

## Risk Dashboard

Monitors loan quality and portfolio risk.

### KPIs

- Risky Loans
- Risky Portfolio
- Risk Ratio
- Default Rate
- Average Interest Rate
- Average Debt-to-Income Ratio

---

## Financial Dashboard

Measures profitability and repayment performance.

### KPIs

- Total Revenue
- Interest Income
- Principal Received
- Collection Rate
- Revenue Yield
- Outstanding Balance Percentage

---

## Borrower Dashboard

Analyzes borrower demographics and financial characteristics.

### KPIs

- Total Borrowers
- Average Annual Income
- Average Debt-to-Income Ratio
- Average Interest Rate
- Average Installment
- Total Funded Amount

---

## Credit History Dashboard

Evaluates borrower credit behavior and historical credit performance.

### KPIs

- Average Credit Utilization
- Total Credit Limit
- Open Credit Lines
- Delinquent Accounts
- Public Bankruptcies
- Average Credit History Length

---

# Key Features

- End-to-End Data Analytics Pipeline
- Python Exploratory Data Analysis
- Enterprise Star Schema Design
- SQL Business Analytics
- SQL Reporting Layer
- Interactive Power BI Dashboards
- Dynamic KPI Cards
- Cross Filtering
- Drill-through Analysis
- Business-Oriented Insights
- Fully Documented Project

---

# Repository Structure

```
Financial-Loan-Analytics
│
├── README.md                
│
├── 02_Documentation
├── 03_SQL
├── 04_Python
├── 05_Power_BI
├── 06_Images
├── 07_Dataset
│
├── LICENSE
```

---

# Business Value

This solution enables organizations to:

- Monitor lending performance.
- Improve portfolio management.
- Detect high-risk loans.
- Evaluate financial performance.
- Analyze borrower behavior.
- Understand historical credit patterns.
- Support data-driven lending decisions.

---

# Documentation

The project includes detailed documentation covering every phase of development:

- Dataset Documentation
- Data Dictionary
- Data Cleaning
- Data Quality Assessment
- ETL Documentation
- EDA Documentation
- Data Model Documentation
- Star Schema Design
- SQL Business Analytics
- SQL Reporting Views
- Power BI Report Documentation
- Business Requirements
- Project Workflow
- Project Architecture
- DAX Measures
- SQL Optimization
- Project Learnings
- Technology Stack

---

# Future Enhancements

- Predictive loan default modeling.
- Credit risk scoring using machine learning.
- Loan approval recommendation system.
- Automated data refresh.
- Real-time dashboard integration.
- Executive scorecards with alerts.

---

# License

This project is licensed under the MIT License.

---