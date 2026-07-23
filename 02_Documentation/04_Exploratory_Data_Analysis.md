# Exploratory Data Analysis (EDA)

## Financial Loan Analytics Project

### Objective

The purpose of Exploratory Data Analysis (EDA) is to understand the characteristics of the loan portfolio, borrower profiles, repayment behavior, and credit risk patterns.

The insights generated during this phase support the design of the analytical data model, SQL reporting views, and Power BI dashboards.

---

# Section 1 – Loan Portfolio Overview

## Objective

The objective of this section is to understand the overall composition of the lending portfolio by analyzing the total number of loans, funded loan amount, average loan size, loan grades, loan terms, loan status, and loan purposes.

This analysis provides a high-level view of the portfolio before performing detailed borrower, credit risk, and repayment analysis.

---

# Business Question 1

## What is the total number of loans in the portfolio?

### Business Importance

The total number of loans represents the size of the lending portfolio and provides the foundation for all subsequent portfolio analysis.

### Key Findings

- Total Loans: **10,000**

### Business Action

The portfolio contains a sufficiently large number of loan records for meaningful analytical reporting and performance evaluation.

---

# Business Question 2

## What is the total funded loan amount?

### Business Importance

The total funded amount represents the lender's total lending exposure across the portfolio.

### Key Findings

- Total Funded Loan Amount: **$163,619,225.00**

### Business Action

Monitoring the total funded amount helps management understand portfolio growth and capital allocation.

---

# Business Question 3

## What is the average loan amount?

### Business Importance

The average loan amount indicates the typical borrowing amount requested by customers.

### Key Findings

- Average Loan Amount: **$16,361.92**

### Business Action

Average loan size can be monitored over time to identify shifts in customer borrowing behaviour.

---

# Business Question 4

## How are loans distributed across loan grades?

### Business Importance

Loan grades represent borrower credit quality and provide an overview of the portfolio's risk distribution.

### Key Findings

| Grade | Number of Loans |
|--------|----------------:|
| A | 2,459 |
| B | 3,037 |
| C | 2,653 |
| D | 1,446 |
| E | 335 |
| F | 58 |
| G | 12 |

The majority of loans belong to **Grades A, B, and C**, indicating that the portfolio is primarily composed of low-to-medium credit risk borrowers.

### Business Action

Continue monitoring lower grade loans (Grades D–G) as they generally carry higher credit risk.

---

# Business Question 5

## What is the distribution of loan terms?

### Business Importance

Loan term analysis helps understand borrower repayment preferences and portfolio maturity.

### Key Findings

| Loan Term | Number of Loans |
|-----------|----------------:|
| 36 Months | 6,970 |
| 60 Months | 3,030 |

Approximately 70% of borrowers selected **36-month loans**, indicating a preference for shorter repayment periods.

### Business Action

Use loan term trends when planning future lending products and repayment strategies.

---

# Business Question 6

## What is the distribution of loan status?

### Business Importance

Loan status provides a snapshot of the current health of the lending portfolio.

### Key Findings

| Loan Status | Number of Loans |
|-------------|----------------:|
| Current | 9,375 |
| Fully Paid | 447 |
| In Grace Period | 67 |
| Late (31–120 Days) | 66 |
| Late (16–30 Days) | 38 |
| Charged Off | 7 |

The majority of loans are currently active, while only a very small proportion has been charged off.

### Business Action

Continue monitoring delinquent loans to identify early warning signals before they progress to default.

---

# Business Question 7

## Which loan purposes are most common?

### Business Importance

Understanding why customers borrow money helps identify the primary lending segments and supports product strategy.

### Key Findings

| Loan Purpose | Number of Loans |
|--------------|----------------:|
| Debt Consolidation | 5,144 |
| Credit Card | 2,249 |
| Other | 914 |
| Home Improvement | 680 |
| Major Purchase | 303 |
| Medical | 162 |
| House | 151 |
| Car | 131 |
| Small Business | 125 |
| Moving | 69 |
| Vacation | 62 |
| Renewable Energy | 10 |

Debt consolidation accounts for more than half of all loans, followed by credit card refinancing.

### Business Action

Debt consolidation should remain a primary focus area for lending products, while smaller loan categories may require targeted marketing strategies.

---

# Section Summary

The Loan Portfolio Overview reveals that the portfolio contains 10,000 loans with a total funded value exceeding $163 million. Most borrowers selected 36-month loan terms, and the majority of loans fall within Grades A, B, and C, indicating a portfolio concentrated in relatively lower-risk borrowers. Debt consolidation and credit card refinancing represent the largest borrowing purposes, highlighting the primary financial needs of customers.

---

# Section 2 – Borrower Profile Analysis

## Objective

The objective of this section is to understand the characteristics of borrowers by analyzing application type, home ownership, annual income, geographical distribution, and debt-to-income ratio.

Understanding borrower demographics and financial characteristics helps identify customer segments and supports future lending decisions.

---

# Business Question 8

## What is the distribution of application types?

### Business Importance

Application type identifies whether borrowers apply individually or jointly, helping understand borrowing behavior and customer profiles.

### Key Findings

| Application Type | Number of Loans |
|------------------|----------------:|
| Individual | 8,505 |
| Joint | 1,495 |

Approximately **85%** of borrowers submitted individual loan applications, while **15%** applied jointly.

### Business Action

Individual borrowers represent the primary customer segment and should remain the focus of portfolio monitoring and product development.

---

# Business Question 9

## What is the distribution of home ownership?

### Business Importance

Home ownership provides insight into borrowers' financial stability and housing characteristics.

### Key Findings

| Home Ownership | Number of Borrowers |
|----------------|--------------------:|
| Mortgage | 4,789 |
| Rent | 3,858 |
| Own | 1,353 |

Mortgage holders represent the largest borrower group, followed by renters.

### Business Action

Housing status can be incorporated into borrower segmentation and future credit risk analysis.

---

# Business Question 10

## What is the distribution of annual income?

### Business Importance

Annual income reflects borrower earning capacity and supports affordability analysis.

### Key Findings

| Metric | Value |
|--------|-------:|
| Average Annual Income | $79,222.15 |
| Median Annual Income | $65,000.00 |
| Minimum | $0.00 |
| Maximum | $2,300,000.00 |

The income distribution is positively skewed due to a relatively small number of high-income borrowers.

### Business Action

Annual income should be evaluated together with loan amount and debt-to-income ratio when assessing borrower affordability.

---

# Business Question 11

## Which states have the highest number of borrowers?

### Business Importance

Geographical analysis identifies regions with the highest lending activity.

### Key Findings

| State | Number of Borrowers |
|-------|--------------------:|
| California | 1,330 |
| Texas | 806 |
| New York | 793 |
| Florida | 732 |
| Illinois | 382 |
| New Jersey | 338 |
| Ohio | 338 |
| Georgia | 334 |
| North Carolina | 299 |
| Pennsylvania | 298 |

California contributes the highest number of borrowers within the portfolio.

### Business Action

High-volume states should receive additional regional performance analysis and marketing attention.

---

# Business Question 12

## What is the distribution of debt-to-income ratio?

### Business Importance

Debt-to-income ratio is one of the most important affordability indicators used during credit assessment.

### Key Findings

| Metric | Value |
|--------|-------:|
| Average DTI | 19.31 |
| Median DTI | 17.57 |
| Minimum | 0.00 |
| Maximum | 469.09 |

Most borrowers maintain relatively moderate debt-to-income ratios, although several extreme values exist within the portfolio.

### Business Action

Borrowers with unusually high debt-to-income ratios should receive additional risk assessment during loan underwriting.

---

# Section Summary

The borrower profile analysis shows that the lending portfolio primarily consists of individual applicants, mortgage holders, and borrowers with moderate annual incomes. California represents the largest borrower market, while the overall debt-to-income distribution suggests that most customers maintain manageable debt levels.

---

# Section 3 – Loan Performance Analysis

## Objective

The objective of this section is to evaluate the financial performance of the loan portfolio by analyzing outstanding balances, principal repayments, interest income, and repayment trends across different loan grades and loan purposes.

This analysis helps understand the current financial position of the portfolio and identifies which customer segments contribute the most to loan repayments.

---

# Business Question 13

## What is the total outstanding loan balance?

### Business Importance

Outstanding loan balance represents the remaining amount borrowers owe to the lender. It reflects the lender's current financial exposure and is one of the most important portfolio monitoring metrics.

### Key Findings

- **Total Outstanding Loan Balance:** **$144,589,166.10**

The majority of the funded loan amount is still outstanding, indicating that most loans remain active within the portfolio.

### Business Action

Monitor outstanding balances regularly to assess portfolio growth, repayment progress, and future credit exposure.

---

# Business Question 14

## How much principal has been repaid?

### Business Importance

Principal repayment measures how much of the original loan amount has been recovered from borrowers.

### Key Findings

- **Total Principal Repaid:** **$18,944,484.66**

A significant portion of the principal has already been recovered while a large amount remains outstanding.

### Business Action

Track principal repayments to evaluate loan recovery performance and portfolio health over time.

---

# Business Question 15

## How much interest income has been generated?

### Business Importance

Interest payments represent one of the primary revenue sources for lending institutions.

### Key Findings

- **Total Interest Earned:** **$5,996,667.81**

The portfolio has generated nearly **$6 million** in interest income from borrower repayments.

### Business Action

Interest income should be continuously monitored together with repayment trends to evaluate portfolio profitability.

---

# Business Question 16

## Which loan grades generate the highest repayment amounts?

### Business Importance

Comparing repayments across loan grades helps identify which borrower risk segments contribute most to portfolio repayments.

### Key Findings

| Grade | Total Repayment ($) |
|-------|--------------------:|
| B | 7,083,651.15 |
| C | 6,863,093.37 |
| A | 5,643,117.75 |
| D | 3,910,295.06 |
| E | 1,169,410.77 |
| F | 214,631.58 |
| G | 58,148.05 |

Grades **B**, **C**, and **A** contribute the largest repayment amounts, while Grades **F** and **G** contribute only a small share.

### Business Action

Continue monitoring lower-grade loans while maintaining a balanced lending strategy across different borrower risk categories.

---

# Business Question 17

## Which loan purposes generate the highest repayment amounts?

### Business Importance

Loan purpose analysis identifies the borrower segments contributing the highest repayment volume.

### Key Findings

| Loan Purpose | Total Repayment ($) |
|--------------|--------------------:|
| Debt Consolidation | 13,726,052.86 |
| Credit Card | 4,999,259.15 |
| Other | 1,998,309.05 |
| Home Improvement | 1,766,449.23 |
| Major Purchase | 836,225.88 |
| Medical | 421,690.19 |
| House | 415,133.90 |
| Small Business | 367,686.36 |
| Car | 188,033.82 |
| Moving | 127,534.32 |
| Vacation | 81,288.27 |
| Renewable Energy | 14,684.71 |

Debt consolidation loans contribute the highest repayment volume, followed by credit card loans.

### Business Action

Debt consolidation and credit card lending represent the strongest repayment segments and may offer opportunities for future portfolio growth.

---

# Business Question 18

## What is the average outstanding balance by loan grade?

### Business Importance

Average outstanding balance measures the remaining lending exposure across different borrower credit grades.

### Key Findings

| Grade | Average Outstanding Balance ($) |
|-------|--------------------------------:|
| A | 13,394.98 |
| B | 14,410.41 |
| C | 14,944.35 |
| D | 14,813.66 |
| E | 16,062.29 |
| F | 20,092.13 |
| G | 22,700.07 |

Higher-risk loan grades generally maintain larger outstanding balances.

### Business Action

Higher-grade exposures should continue to be monitored to ensure repayment performance remains stable.

---

# Business Question 19

## What is the repayment composition of the loan portfolio?

### Business Importance

Repayment composition compares outstanding balances, recovered principal, and earned interest to understand the current financial position of the portfolio.

### Key Findings

| Category | Amount ($) |
|----------|-----------:|
| Outstanding Balance | 144,589,166.10 |
| Principal Repaid | 18,944,484.66 |
| Interest Earned | 5,996,667.81 |

The portfolio is primarily composed of active outstanding balances, while principal and interest repayments continue to accumulate over the life of the loans.

### Business Action

Regularly tracking repayment composition helps management monitor portfolio performance, lending exposure, and revenue generation.

---

# Section Summary

The loan performance analysis shows that the portfolio maintains over **$144 million** in outstanding loan balances while generating nearly **$19 million** in principal repayments and approximately **$6 million** in interest income. Loan Grades **B**, **C**, and **A** contribute the largest repayment amounts, and debt consolidation loans account for the highest repayment volume. These findings indicate that the portfolio remains active, financially healthy, and concentrated in its primary lending segments.

---

# Section 4 – Credit Risk Analysis

## Objective

The objective of this section is to evaluate borrower credit quality by analyzing loan grades, interest rates, debt-to-income ratios, public bankruptcies, historical payment behavior, credit utilization, and recent credit inquiries.

These indicators help identify borrower risk characteristics and provide insights into the overall risk profile of the lending portfolio.

---

# Business Question 20

## How are borrowers distributed across credit grades?

### Business Importance

Loan grades classify borrowers based on their credit quality. Understanding the distribution of loan grades helps evaluate the overall risk composition of the lending portfolio.

### Key Findings

| Grade | Number of Loans |
|------|----------------:|
| A | 2,459 |
| B | 3,037 |
| C | 2,653 |
| D | 1,446 |
| E | 335 |
| F | 58 |
| G | 12 |

Most borrowers belong to Grades **A**, **B**, and **C**, indicating that the majority of loans were issued to relatively stronger credit profiles.

### Business Action

Continue maintaining a balanced lending strategy while closely monitoring higher-risk grades (E, F, and G).

---

# Business Question 21

## What is the average interest rate by loan grade?

### Business Importance

Interest rates are determined based on borrower credit risk. Higher-risk borrowers generally receive loans with higher interest rates.

### Key Findings

| Grade | Average Interest Rate (%) |
|------|--------------------------:|
| A | 6.74 |
| B | 10.52 |
| C | 14.18 |
| D | 19.11 |
| E | 25.10 |
| F | 29.40 |
| G | 30.80 |

Average interest rates increase consistently from Grade A to Grade G, reflecting risk-based loan pricing.

### Business Action

Regularly review pricing strategies to ensure interest rates appropriately compensate for increased credit risk.

---

# Business Question 22

## Which loan grades have the highest average debt-to-income ratio?

### Business Importance

Debt-to-income (DTI) ratio measures borrower affordability and is widely used during credit assessment.

### Key Findings

| Grade | Average DTI |
|------|------------:|
| A | 16.58 |
| B | 18.71 |
| C | 20.36 |
| D | 22.03 |
| E | 23.71 |
| F | 24.71 |
| G | 23.84 |

Borrowers in lower credit grades generally maintain higher debt-to-income ratios compared to higher-quality borrowers.

### Business Action

High DTI borrowers should receive additional affordability assessments during the loan approval process.

---

# Business Question 23

## What is the distribution of public bankruptcies?

### Business Importance

Public bankruptcy records indicate previous financial distress and are valuable predictors of future credit risk.

### Key Findings

| Public Bankruptcies | Number of Borrowers |
|--------------------:|--------------------:|
| 0 | 8,785 |
| 1 | 1,195 |
| 2 | 17 |
| 3 | 3 |

The majority of borrowers have no recorded bankruptcies, while only a small proportion have one or more bankruptcy records.

### Business Action

Borrowers with previous bankruptcies should receive additional credit evaluation before loan approval.

---

# Business Question 24

## What is the distribution of historical failed payments?

### Business Importance

Historical failed payments provide insight into a borrower's previous repayment behavior and potential repayment risk.

### Key Findings

| Historical Failed Payments | Number of Borrowers |
|---------------------------:|--------------------:|
| 0 | 8,586 |
| 1 | 1,288 |
| 2 | 78 |
| 3 | 27 |
| 4 | 12 |
| 5 | 4 |
| 6 | 2 |
| 7 | 2 |
| 52 | 1 |

Most borrowers have no history of failed payments, although a small number have experienced multiple repayment failures.

### Business Action

Borrowers with repeated payment failures should be monitored more closely during credit assessment and portfolio management.

---

# Business Question 25

## What is the average credit utilization by loan grade?

### Business Importance

Credit utilization measures how much available credit borrowers are currently using. Higher utilization may indicate increased financial pressure.

### Key Findings

| Grade | Average Credit Utilized |
|------|------------------------:|
| A | 49,186.36 |
| B | 50,870.86 |
| C | 51,200.24 |
| D | 52,876.90 |
| E | 54,169.02 |
| F | 66,718.38 |
| G | 61,337.92 |

Borrowers in lower credit grades generally utilize a larger portion of their available credit.

### Business Action

Monitor borrowers with high credit utilization to identify potential repayment risks before delinquency occurs.

---

# Business Question 26

## Which loan grades have the highest average number of credit inquiries?

### Business Importance

Recent credit inquiries may indicate active borrowing behavior and can serve as an early indicator of increased credit demand.

### Key Findings

| Grade | Average Credit Inquiries |
|------|-------------------------:|
| A | 1.51 |
| B | 1.88 |
| C | 2.16 |
| D | 2.36 |
| E | 2.49 |
| F | 2.29 |
| G | 2.08 |

Average credit inquiries generally increase from Grade A to Grade E, suggesting that higher-risk borrowers tend to apply for credit more frequently.

### Business Action

Credit inquiry history should be considered alongside other borrower characteristics when evaluating future lending decisions.

---

# Section Summary

The credit risk analysis indicates that the loan portfolio is primarily composed of borrowers in Grades A, B, and C. Interest rates increase consistently across lower credit grades, reflecting effective risk-based pricing. Higher-risk borrowers generally exhibit higher debt-to-income ratios, greater credit utilization, and more credit inquiries. Most borrowers have no bankruptcy records or historical failed payments, suggesting that the overall portfolio maintains a relatively healthy credit profile while still requiring focused monitoring of higher-risk customer segments.

---

# Section 5 – Lending Trends & Portfolio Segmentation

## Objective

The objective of this section is to analyze how the loan portfolio is distributed across different customer segments, loan purposes, geographic regions, loan terms, and application types.

Understanding these lending patterns helps identify where capital is concentrated, which customer segments receive the most funding, and how the portfolio is diversified.

---

# Business Question 27

## Which loan purposes receive the highest total funded loan amount?

### Business Importance

Loan purpose analysis helps identify where the lender allocates the largest share of its lending capital. Understanding customer borrowing needs supports better product development and lending strategies.

### Key Findings

| Loan Purpose | Total Loan Amount ($) |
|--------------|----------------------:|
| Debt Consolidation | 90,767,925 |
| Credit Card | 34,951,225 |
| Other | 11,819,025 |
| Home Improvement | 11,719,225 |
| Major Purchase | 4,752,425 |
| House | 2,689,275 |
| Small Business | 2,477,500 |
| Medical | 1,836,800 |
| Car | 1,361,250 |
| Moving | 682,675 |
| Vacation | 421,900 |
| Renewable Energy | 140,000 |

Debt consolidation accounts for the largest share of funded loans, followed by credit card refinancing. Together, these categories represent the primary lending focus of the portfolio.

### Business Action

Continue monitoring demand for debt consolidation and credit card loans while evaluating opportunities to expand lending in smaller market segments.

---

# Business Question 28

## Which states receive the highest total funded loan amount?

### Business Importance

Geographic analysis identifies the lender's strongest lending markets and helps support regional business planning.

### Key Findings

| State | Total Loan Amount ($) |
|-------|----------------------:|
| CA | 22,073,700 |
| TX | 13,755,275 |
| NY | 12,589,650 |
| FL | 11,203,675 |
| IL | 6,776,600 |
| NJ | 5,665,850 |
| GA | 5,545,300 |
| OH | 5,434,125 |
| NC | 4,809,225 |
| PA | 4,665,825 |

California receives the highest funded loan amount, followed by Texas, New York, and Florida. These states represent the lender's largest lending markets.

### Business Action

Focus regional marketing and customer acquisition efforts in high-performing states while exploring growth opportunities in underrepresented regions.

---

# Business Question 29

## How is the funded loan amount distributed by home ownership?

### Business Importance

Home ownership status provides insight into the types of borrowers receiving loans and helps evaluate lending across different customer profiles.

### Key Findings

| Home Ownership | Total Loan Amount ($) |
|---------------|----------------------:|
| Mortgage | 86,819,675 |
| Rent | 55,579,200 |
| Own | 21,220,350 |

Borrowers with mortgages account for the largest share of funded loans, followed by renters. Homeowners without mortgages represent the smallest lending segment.

### Business Action

Continue evaluating lending opportunities across different home ownership groups while maintaining balanced portfolio diversification.

---

# Business Question 30

## What is the average installment amount by loan grade?

### Business Importance

Average installment amounts indicate borrowers' monthly repayment obligations and help evaluate affordability across credit grades.

### Key Findings

| Grade | Average Installment ($) |
|------|------------------------:|
| A | 458.22 |
| B | 456.28 |
| C | 479.49 |
| D | 505.76 |
| E | 581.00 |
| F | 709.86 |
| G | 864.65 |

Average installment amounts generally increase as credit grades become riskier, reflecting higher interest rates and repayment obligations.

### Business Action

Monitor repayment affordability for higher-risk borrowers with larger monthly installment amounts.

---

# Business Question 31

## How is the portfolio distributed across loan terms?

### Business Importance

Loan term analysis helps understand borrower preferences between shorter and longer repayment periods.

### Key Findings

| Loan Term (Months) | Number of Loans |
|-------------------:|----------------:|
| 36 | 6,970 |
| 60 | 3,030 |

Approximately 70% of borrowers choose 36-month loans, while 30% select 60-month loans, indicating a strong preference for shorter repayment terms.

### Business Action

Continue offering flexible repayment options while ensuring pricing appropriately reflects differences in loan duration.

---

# Business Question 32

## How is the funded loan amount distributed by application type?

### Business Importance

Application type analysis compares lending between individual and joint loan applicants.

### Key Findings

| Application Type | Total Loan Amount ($) |
|-----------------|----------------------:|
| Individual | 133,943,925 |
| Joint | 29,675,300 |

Individual applications account for the overwhelming majority of funded loan amounts, indicating that most customers borrow independently.

### Business Action

Continue optimizing products for individual borrowers while evaluating opportunities to expand joint lending products where appropriate.

---

# Business Question 33

## Which loan grades receive the highest total funded loan amount?

### Business Importance

This analysis evaluates how lending capital is allocated across different borrower credit grades.

### Key Findings

| Grade | Total Loan Amount ($) |
|------|----------------------:|
| B | 49,355,200 |
| C | 44,678,275 |
| A | 37,867,450 |
| D | 24,024,175 |
| E | 6,117,450 |
| F | 1,271,525 |
| G | 305,150 |

Most lending capital is allocated to Grades B, C, and A, while only a small portion is allocated to higher-risk Grades E, F, and G.

### Business Action

Maintain a balanced lending strategy by continuing to prioritize stronger credit grades while carefully managing exposure to higher-risk borrowers.

---

# Section Summary

The lending trends analysis shows that the portfolio is primarily concentrated in debt consolidation and credit card loans, with California, Texas, New York, and Florida representing the largest lending markets. Borrowers with mortgages receive the highest funded loan amounts, while most customers prefer 36-month loan terms over longer repayment periods. Individual loan applications dominate the portfolio, and the majority of lending capital is allocated to Grades A, B, and C, indicating a strong focus on relatively lower-risk borrowers. Overall, the portfolio demonstrates a diversified lending strategy with concentration in its core customer segments.

---

