# SQL Business Analytics Documentation

## Project

Financial Loan Analytics

---

# Objective

The objective of this phase is to answer real-world business questions using SQL on the dimensional data warehouse created during the Star Schema Design phase.

Instead of producing simple reports or KPI dashboards, this phase focuses on solving business problems that support executive decision-making, portfolio monitoring, risk management, customer analysis, and operational improvements.

The SQL queries are written using the Kimball Star Schema, where descriptive business information is retrieved through dimension tables and business measures are analyzed from the fact table.

---

# Executive Business Analytics

Executive Analytics provides a high-level overview of the lending portfolio. The analyses in this section are intended for senior management, including executives, business leaders, and decision-makers who require summarized insights into portfolio performance, lending strategy, profitability, and growth trends.

---

## Business Question 1

### Business Question

What is the overall financial health of the loan portfolio?

### Business Need

Executives need a consolidated view of portfolio performance to evaluate the amount of capital funded, recovered, and currently outstanding. This provides an immediate assessment of overall business health.

### SQL Query

```sql
SELECT
    COUNT(*) AS total_loans,
    ROUND(SUM(loan_amount),2) AS total_funded_amount,
    ROUND(SUM(paid_total),2) AS total_amount_recovered,
    ROUND(SUM(loan_amount - paid_principal),2) AS outstanding_principal,
    ROUND((SUM(paid_total)/SUM(loan_amount))*100,2) AS recovery_rate
FROM fact_loan;
```

### Business Insight

The query summarizes the entire lending portfolio into a single executive view, allowing management to understand funding, recovery, outstanding balances, and overall recovery efficiency.

### Business Action

Monitor recovery performance regularly and investigate significant increases in outstanding principal to reduce future credit losses.

---

## Business Question 2

### Business Question

Which loan purposes receive the highest amount of funding?

### Business Need

Understanding how capital is distributed across loan purposes helps management identify lending priorities and evaluate concentration risk.

### SQL Query

```sql
SELECT
    p.loan_purpose,
    COUNT(*) AS total_loans,
    ROUND(SUM(f.loan_amount),2) AS total_funding,
    ROUND(AVG(f.loan_amount),2) AS average_loan_amount
FROM fact_loan f
JOIN dim_purpose p
ON f.purpose_key=p.purpose_key
GROUP BY p.loan_purpose
ORDER BY total_funding DESC;
```

### Business Insight

Funding concentration reveals which borrowing purposes dominate the portfolio. Heavy concentration in one category may expose the institution to sector-specific risks.

### Business Action

Maintain a diversified lending portfolio by monitoring exposure across different loan purposes.

---

## Business Question 3

### Business Question

Which states receive the highest total loan funding?

### Business Need

Geographic lending analysis helps executives identify regional growth opportunities and monitor concentration risk across different states.

### SQL Query

```sql
SELECT
    s.state,
    COUNT(*) AS total_loans,
    ROUND(SUM(f.loan_amount),2) AS total_funding,
    ROUND(AVG(f.loan_amount),2) AS average_loan
FROM fact_loan f
JOIN dim_state s
ON f.state_key=s.state_key
GROUP BY s.state
ORDER BY total_funding DESC;
```

### Business Insight

Some states contribute significantly more funding than others, indicating stronger market demand or greater business presence.

### Business Action

Increase marketing efforts in high-performing regions while evaluating expansion opportunities in underpenetrated markets.

---

## Business Question 4

### Business Question

How is the loan portfolio distributed across credit grades?

### Business Need

Credit grade distribution provides an overview of portfolio quality and helps management evaluate lending risk.

### SQL Query

```sql
SELECT
    l.grade,
    COUNT(*) AS total_loans,
    ROUND(SUM(f.loan_amount),2) AS total_funding,
    ROUND(AVG(l.interest_rate),2) AS average_interest_rate
FROM fact_loan f
JOIN dim_loan l
ON f.loan_detail_key=l.loan_detail_key
GROUP BY l.grade
ORDER BY total_funding DESC;
```

### Business Insight

The distribution of funding across grades highlights the institution's risk appetite and overall credit strategy.

### Business Action

Regularly review exposure to lower credit grades to maintain an appropriate balance between profitability and risk.

---

## Business Question 5

### Business Question

How has loan funding changed over time?

### Business Need

Monitoring funding trends helps executives evaluate business growth and changing customer demand over time.

### SQL Query

```sql
SELECT
    d.issue_year,
    COUNT(*) AS loans_issued,
    ROUND(SUM(f.loan_amount),2) AS total_funding
FROM fact_loan f
JOIN dim_date d
ON f.date_key=d.date_key
GROUP BY d.issue_year
ORDER BY d.issue_year;
```

### Business Insight

Year-over-year funding trends indicate whether the lending business is expanding, stabilizing, or declining.

### Business Action

Use funding trends to support strategic planning, budgeting, and future growth initiatives.

---

## Business Question 6

### Business Question

What is the distribution of loans by current loan status?

### Business Need

Loan status is one of the strongest indicators of portfolio quality and operational performance.

### SQL Query

```sql
SELECT
    l.loan_status,
    COUNT(*) AS total_loans,
    ROUND(COUNT(*)*100.0/(SELECT COUNT(*) FROM fact_loan),2) AS portfolio_percentage
FROM fact_loan f
JOIN dim_loan l
ON f.loan_detail_key=l.loan_detail_key
GROUP BY l.loan_status
ORDER BY total_loans DESC;
```

### Business Insight

The proportion of fully paid, current, late, or charged-off loans reflects the overall health of the lending portfolio.

### Business Action

Investigate any increase in delinquent or charged-off loans and strengthen collection strategies where necessary.

---

## Business Question 7

### Business Question

How does funding vary by income verification status?

### Business Need

Income verification is a critical underwriting control. This analysis evaluates whether lending practices align with verification policies.

### SQL Query

```sql
SELECT
    b.verified_income,
    COUNT(*) AS total_loans,
    ROUND(SUM(f.loan_amount),2) AS total_funding,
    ROUND(AVG(f.loan_amount),2) AS average_loan
FROM fact_loan f
JOIN dim_borrower b
ON f.borrower_key=b.borrower_key
GROUP BY b.verified_income
ORDER BY total_funding DESC;
```

### Business Insight

Comparing funding across verification categories helps assess the effectiveness of underwriting policies.

### Business Action

Prioritize lending to verified borrowers while reviewing approval policies for non-verified applicants.

---

## Business Question 8

### Business Question

Which loan terms account for the largest lending volume?

### Business Need

Loan term analysis helps management understand portfolio duration and repayment exposure.

### SQL Query

```sql
SELECT
    l.term,
    COUNT(*) AS total_loans,
    ROUND(SUM(f.loan_amount),2) AS total_funding,
    ROUND(AVG(f.loan_amount),2) AS average_loan
FROM fact_loan f
JOIN dim_loan l
ON f.loan_detail_key=l.loan_detail_key
GROUP BY l.term
ORDER BY total_funding DESC;
```

### Business Insight

The distribution of funding across loan terms highlights whether the institution primarily issues short-term or long-term loans.

### Business Action

Balance the loan portfolio to maintain sustainable cash flow and manage long-term credit exposure.

---

## Business Question 9

### Business Question

Which months consistently record the highest lending activity?

### Business Need

Understanding seasonal lending patterns helps management optimize staffing, marketing, and liquidity planning.

### SQL Query

```sql
SELECT
    d.month_name,
    COUNT(*) AS total_loans,
    ROUND(SUM(f.loan_amount),2) AS total_funding
FROM fact_loan f
JOIN dim_date d
ON f.date_key=d.date_key
GROUP BY d.month_number,d.month_name
ORDER BY d.month_number;
```

### Business Insight

Monthly lending patterns reveal seasonal fluctuations in borrowing demand.

### Business Action

Align marketing campaigns and operational resources with peak lending periods.

---

## Business Question 10

### Business Question

Which credit grades generate the highest interest income?

### Business Need

Interest income is the primary revenue source for lending institutions. Understanding which credit grades generate the most interest supports profitability analysis.

### SQL Query

```sql
SELECT
    l.grade,
    ROUND(SUM(f.paid_interest),2) AS total_interest_received,
    ROUND(AVG(l.interest_rate),2) AS average_interest_rate
FROM fact_loan f
JOIN dim_loan l
ON f.loan_detail_key=l.loan_detail_key
GROUP BY l.grade
ORDER BY total_interest_received DESC;
```

### Business Insight

Higher-risk grades often generate greater interest income due to higher interest rates, but they also carry increased default risk.

### Business Action

Balance profitability and portfolio quality by monitoring interest income alongside credit risk indicators.

---

# Summary

Executive Business Analytics provides a strategic overview of the lending portfolio by analyzing funding distribution, geographic performance, credit quality, lending trends, underwriting practices, and profitability. These analyses support informed decision-making and establish the foundation for deeper portfolio, customer, risk, and financial analytics.

---

# Portfolio Analytics

Portfolio Analytics evaluates the composition, performance, profitability, and exposure of the lending portfolio. These analyses help lending managers understand where capital is invested, identify concentration risks, measure portfolio profitability, and support strategic lending decisions.

---

# Question 11: Which loan purposes have the highest outstanding principal?

## Business Need

Understanding outstanding principal by loan purpose helps identify where the institution's capital remains exposed. This enables lending teams to monitor repayment performance and evaluate concentration risk across lending products.

## SQL Query

```sql
SELECT
    p.loan_purpose,
    COUNT(*) AS total_loans,
    ROUND(SUM(f.loan_amount - f.paid_principal),2) AS outstanding_principal
FROM fact_loan f
JOIN dim_purpose p
    ON f.purpose_key = p.purpose_key
GROUP BY p.loan_purpose
ORDER BY outstanding_principal DESC;
```

## Business Insight

Loan purposes with the highest outstanding principal represent the largest share of capital still awaiting repayment. Higher exposure requires continuous monitoring to minimize future credit risk.

## Business Action

- Monitor repayment trends for high-exposure loan purposes.
- Introduce stricter underwriting if outstanding balances continue increasing.
- Diversify lending across multiple loan purposes.

---

# Question 12: Which credit grades contribute the largest outstanding loan balances?

## Business Need

Credit grades indicate borrower risk levels. Measuring outstanding balances by grade helps evaluate whether lending exposure aligns with the institution's risk appetite.

## SQL Query

```sql
SELECT
    l.grade,
    COUNT(*) AS total_loans,
    ROUND(SUM(f.loan_amount - f.paid_principal),2) AS outstanding_balance
FROM fact_loan f
JOIN dim_loan l
    ON f.loan_detail_key = l.loan_detail_key
GROUP BY l.grade
ORDER BY outstanding_balance DESC;
```

## Business Insight

Large outstanding balances concentrated within specific credit grades may expose the lender to elevated repayment risk.

## Business Action

- Monitor portfolio concentration by credit grade.
- Limit exposure to higher-risk grades.
- Periodically review lending policies by borrower grade.

---

# Question 13: Which states have the highest outstanding portfolio value?

## Business Need

Regional exposure analysis identifies states where significant lending capital remains outstanding. Geographic diversification reduces concentration risk.

## SQL Query

```sql
SELECT
    s.state,
    COUNT(*) AS total_loans,
    ROUND(SUM(f.loan_amount - f.paid_principal),2) AS outstanding_balance
FROM fact_loan f
JOIN dim_state s
    ON f.state_key = s.state_key
GROUP BY s.state
ORDER BY outstanding_balance DESC;
```

## Business Insight

Certain states contribute a significantly larger portion of the outstanding portfolio, indicating higher regional financial exposure.

## Business Action

- Diversify lending across regions.
- Monitor economic conditions in high-exposure states.
- Review regional lending strategies regularly.

---

# Question 14: Which loan terms generate the highest interest income?

## Business Need

Different loan terms produce different levels of interest income. Understanding profitability by term supports product strategy and pricing decisions.

## SQL Query

```sql
SELECT
    l.term,
    ROUND(SUM(f.paid_interest),2) AS interest_income,
    ROUND(AVG(f.paid_interest),2) AS average_interest
FROM fact_loan f
JOIN dim_loan l
    ON f.loan_detail_key = l.loan_detail_key
GROUP BY l.term
ORDER BY interest_income DESC;
```

## Business Insight

Longer repayment terms often generate greater cumulative interest income but may also increase long-term credit exposure.

## Business Action

- Balance profitability with portfolio risk.
- Optimize product offerings across loan terms.
- Monitor repayment performance for long-term loans.

---

# Question 15: What is the average loan amount by loan purpose?

## Business Need

Average loan size reveals which lending products require greater capital investment per borrower.

## SQL Query

```sql
SELECT
    p.loan_purpose,
    ROUND(AVG(f.loan_amount),2) AS average_loan_amount
FROM fact_loan f
JOIN dim_purpose p
    ON f.purpose_key = p.purpose_key
GROUP BY p.loan_purpose
ORDER BY average_loan_amount DESC;
```

## Business Insight

Some loan purposes consistently require larger funding amounts, increasing capital allocation and financial exposure.

## Business Action

- Monitor capital utilization by lending product.
- Review approval limits for large-ticket loans.
- Optimize portfolio allocation across products.

---

# Question 16: Which credit grades generate the highest average interest income per loan?

## Business Need

Measuring average interest income by credit grade helps assess profitability across different borrower risk categories.

## SQL Query

```sql
SELECT
    l.grade,
    ROUND(AVG(f.paid_interest),2) AS average_interest_received
FROM fact_loan f
JOIN dim_loan l
    ON f.loan_detail_key = l.loan_detail_key
GROUP BY l.grade
ORDER BY average_interest_received DESC;
```

## Business Insight

Higher-risk borrower grades may generate greater interest income, although these returns should always be evaluated alongside potential default risk.

## Business Action

- Compare profitability with default performance.
- Optimize interest pricing based on borrower risk.
- Maintain balanced exposure across credit grades.

---

# Question 17: How is the outstanding loan portfolio distributed across loan terms?

## Business Need

Portfolio concentration by loan term helps evaluate long-term exposure and liquidity risk.

## SQL Query

```sql
SELECT
    l.term,
    ROUND(SUM(f.loan_amount - f.paid_principal),2) AS outstanding_balance,
    ROUND(
        SUM(f.loan_amount - f.paid_principal) * 100 /
        SUM(SUM(f.loan_amount - f.paid_principal)) OVER (),
        2
    ) AS portfolio_percentage
FROM fact_loan f
JOIN dim_loan l
    ON f.loan_detail_key = l.loan_detail_key
GROUP BY l.term
ORDER BY outstanding_balance DESC;
```

## Business Insight

A large concentration of outstanding balances within longer-term loans increases portfolio duration and long-term repayment risk.

## Business Action

- Monitor long-term portfolio concentration.
- Diversify lending across repayment terms.
- Balance liquidity with lending growth.

---

# Question 18: Which issue years contributed the highest loan funding?

## Business Need

Annual funding analysis measures lending growth and identifies periods of high business activity.

## SQL Query

```sql
SELECT
    d.issue_year,
    COUNT(*) AS total_loans,
    ROUND(SUM(f.loan_amount),2) AS total_funding
FROM fact_loan f
JOIN dim_date d
    ON f.date_key = d.date_key
GROUP BY d.issue_year
ORDER BY total_funding DESC;
```

## Business Insight

Funding volumes vary across years, reflecting changes in lending strategy, market demand, and economic conditions.

## Business Action

- Compare annual lending trends.
- Evaluate portfolio growth over time.
- Use historical funding patterns for future planning.

---

# Question 19: Which loan purposes generate the highest interest income?

## Business Need

Understanding profitability by loan purpose helps identify the institution's most valuable lending products.

## SQL Query

```sql
SELECT
    p.loan_purpose,
    ROUND(SUM(f.paid_interest),2) AS total_interest_income
FROM fact_loan f
JOIN dim_purpose p
    ON f.purpose_key = p.purpose_key
GROUP BY p.loan_purpose
ORDER BY total_interest_income DESC;
```

## Business Insight

Certain lending products consistently contribute higher interest revenue, making them important drivers of portfolio profitability.

## Business Action

- Expand profitable lending products responsibly.
- Balance revenue generation with credit quality.
- Review pricing strategies periodically.

---

# Question 20: Which states contribute the highest interest income?

## Business Need

Regional profitability analysis helps identify markets generating the strongest financial returns.

## SQL Query

```sql
SELECT
    s.state,
    ROUND(SUM(f.paid_interest),2) AS total_interest_income
FROM fact_loan f
JOIN dim_state s
    ON f.state_key = s.state_key
GROUP BY s.state
ORDER BY total_interest_income DESC;
```

## Business Insight

Some geographic markets generate significantly more interest income than others, indicating stronger lending opportunities.

## Business Action

- Expand lending in profitable regions.
- Monitor regional repayment performance.
- Balance profitability with geographic diversification.

---

# Borrower Analytics

Borrower Analytics focuses on understanding borrower characteristics, underwriting quality, funding distribution, profitability, and lending exposure across different borrower segments. These analyses help financial institutions improve customer segmentation, optimize lending strategies, strengthen risk management, and maximize portfolio profitability.

---

# Business Question 21

## Business Question

Which homeownership segments receive the highest loan funding?

## Business Need

Financial institutions need to understand which borrower groups receive the largest amount of funding. This helps identify the primary customer segments driving the lending portfolio and supports targeted product development.

## SQL Query

```sql
SELECT
    b.homeownership,
    COUNT(*) AS total_loans,
    ROUND(SUM(f.loan_amount),2) AS total_funding,
    ROUND(AVG(f.loan_amount),2) AS average_loan_amount
FROM fact_loan f
JOIN dim_borrower b
    ON f.borrower_key = b.borrower_key
GROUP BY b.homeownership
ORDER BY total_funding DESC;
```

## Business Insight

The analysis identifies which homeownership categories account for the highest lending volume and average loan size. This provides visibility into borrower segments that contribute most significantly to the institution's lending portfolio.

## Business Action

- Prioritize marketing campaigns toward high-value borrower segments.
- Develop customized loan products for dominant homeownership groups.
- Monitor portfolio concentration to avoid excessive exposure to a single borrower segment.

---

# Business Question 22

## Business Question

Which verified income category receives the highest average loan amount?

## Business Need

Income verification is an important component of the underwriting process. Management needs to understand whether verified borrowers receive higher loan approvals compared to unverified applicants.

## SQL Query

```sql
SELECT
    b.verified_income,
    COUNT(*) AS total_loans,
    ROUND(AVG(f.loan_amount),2) AS average_loan_amount
FROM fact_loan f
JOIN dim_borrower b
    ON f.borrower_key = b.borrower_key
GROUP BY b.verified_income
ORDER BY average_loan_amount DESC;
```

## Business Insight

The results reveal how average loan approvals differ across borrower verification categories. This helps evaluate whether underwriting decisions align with established lending policies.

## Business Action

- Review underwriting consistency across verification categories.
- Strengthen income verification requirements where necessary.
- Improve lending policies to balance growth and credit risk.

---

# Business Question 23

## Business Question

Which application type contributes the largest lending volume?

## Business Need

Understanding whether individual or joint applications contribute more to total lending helps management evaluate borrower preferences and optimize lending products.

## SQL Query

```sql
SELECT
    b.application_type,
    COUNT(*) AS total_loans,
    ROUND(SUM(f.loan_amount),2) AS total_funding,
    ROUND(AVG(f.loan_amount),2) AS average_loan_amount
FROM fact_loan f
JOIN dim_borrower b
    ON f.borrower_key = b.borrower_key
GROUP BY b.application_type
ORDER BY total_funding DESC;
```

## Business Insight

The analysis highlights which application type generates the greatest lending volume and average loan value, enabling better customer segmentation and product planning.

## Business Action

- Expand loan products for the dominant application type.
- Design specialized offerings for underserved borrower groups.
- Allocate marketing resources toward high-performing customer segments.

---

# Business Question 24

## Business Question

Which borrower segments generate the highest interest revenue?

## Business Need

Interest income is a major source of profitability. Management needs to identify which borrower segments contribute the greatest share of interest revenue.

## SQL Query

```sql
SELECT
    b.homeownership,
    ROUND(SUM(f.paid_interest),2) AS total_interest_income
FROM fact_loan f
JOIN dim_borrower b
    ON f.borrower_key = b.borrower_key
GROUP BY b.homeownership
ORDER BY total_interest_income DESC;
```

## Business Insight

The results show which homeownership segments generate the highest interest income, allowing the organization to identify its most profitable customer groups.

## Business Action

- Focus customer retention efforts on profitable borrower segments.
- Balance profitability with portfolio diversification.
- Evaluate pricing strategies across borrower categories.

---

# Business Question 25

## Business Question

Which verified income group has the highest outstanding principal balance?

## Business Need

Outstanding loan balances represent the institution's current lending exposure. Understanding this exposure across verification categories supports effective portfolio monitoring.

## SQL Query

```sql
SELECT
    b.verified_income,
    COUNT(*) AS total_loans,
    ROUND(SUM(f.balance),2) AS outstanding_balance
FROM fact_loan f
JOIN dim_borrower b
    ON f.borrower_key = b.borrower_key
GROUP BY b.verified_income
ORDER BY outstanding_balance DESC;
```

## Business Insight

This analysis identifies the verification groups holding the largest outstanding balances, helping management assess where the greatest lending exposure exists.

## Business Action

- Increase monitoring of high-exposure borrower segments.
- Strengthen repayment monitoring strategies.
- Review underwriting policies for segments with significant outstanding balances.

---

# Business Question 26

## Business Question

Which application type generates the highest average interest income per loan?

## Business Need

Measuring average interest income by application type helps determine which borrower segment contributes more profit on a per-loan basis.

## SQL Query

```sql
SELECT
    b.application_type,
    ROUND(AVG(f.paid_interest),2) AS average_interest_income,
    COUNT(*) AS total_loans
FROM fact_loan f
JOIN dim_borrower b
    ON f.borrower_key = b.borrower_key
GROUP BY b.application_type
ORDER BY average_interest_income DESC;
```

## Business Insight

The analysis compares profitability between individual and joint applications, providing insights into which lending segment delivers stronger financial returns.

## Business Action

- Promote higher-performing lending products.
- Optimize pricing strategies for different application types.
- Incorporate profitability metrics into future product planning.

---

# Borrower Analytics Summary

The Borrower Analytics module evaluates borrower characteristics from multiple business perspectives, including funding distribution, underwriting quality, lending exposure, and profitability. Rather than focusing on descriptive statistics, these analyses support strategic decision-making by identifying valuable customer segments, assessing credit exposure, and improving lending policies. Together, these insights enable financial institutions to optimize portfolio growth while maintaining effective risk management.

---

# Risk Analytics

Risk Analytics focuses on identifying portfolio exposure, evaluating credit quality, monitoring repayment behavior, and assessing concentration risk across different borrower segments. These analyses help financial institutions strengthen risk management practices, optimize lending strategies, and improve portfolio stability while maintaining sustainable profitability.

---

# Business Question 27

## Business Question

Which loan grades have the highest outstanding portfolio exposure?

## Business Need

Loan grades represent different levels of credit risk assigned during underwriting. Understanding outstanding balances across grades helps management identify where the institution's capital is currently exposed and supports portfolio risk monitoring.

## SQL Query

```sql
SELECT
    l.grade,
    COUNT(*) AS total_loans,
    ROUND(SUM(f.balance),2) AS outstanding_balance
FROM fact_loan f
JOIN dim_loan l
    ON f.loan_detail_key = l.loan_detail_key
GROUP BY l.grade
ORDER BY outstanding_balance DESC;
```

## Business Insight

The analysis identifies which loan grades account for the highest outstanding balances. Larger exposure within specific grades may require closer monitoring, enhanced provisioning, and periodic portfolio reviews.

## Business Action

- Monitor high-exposure loan grades more frequently.
- Review underwriting standards for riskier grades.
- Maintain adequate capital reserves for concentrated credit exposure.

---

# Business Question 28

## Business Question

Which loan purposes have the highest outstanding loan balances?

## Business Need

Different borrowing purposes carry different repayment risks. Understanding outstanding balances by loan purpose helps management identify lending categories contributing the greatest portfolio exposure.

## SQL Query

```sql
SELECT
    p.loan_purpose,
    COUNT(*) AS total_loans,
    ROUND(SUM(f.balance),2) AS outstanding_balance
FROM fact_loan f
JOIN dim_purpose p
    ON f.purpose_key = p.purpose_key
GROUP BY p.loan_purpose
ORDER BY outstanding_balance DESC;
```

## Business Insight

The results highlight which loan purposes currently hold the largest unpaid balances. These categories represent key areas where lending risk is concentrated.

## Business Action

- Periodically review lending policies for high-exposure loan purposes.
- Strengthen repayment monitoring for high-balance lending segments.
- Diversify lending across multiple borrowing purposes where appropriate.

---

# Business Question 29

## Business Question

How does the average interest rate vary across loan grades?

## Business Need

Interest rates should reflect the credit risk associated with each loan grade. Evaluating pricing across grades helps determine whether the institution's risk-based pricing strategy is consistent.

## SQL Query

```sql
SELECT
    l.grade,
    ROUND(AVG(l.interest_rate),2) AS average_interest_rate,
    COUNT(*) AS total_loans
FROM fact_loan f
JOIN dim_loan l
    ON f.loan_detail_key = l.loan_detail_key
GROUP BY l.grade
ORDER BY average_interest_rate DESC;
```

## Business Insight

The analysis compares average interest rates across loan grades, providing visibility into how pricing changes as credit risk increases. Consistent pricing reflects effective underwriting practices.

## Business Action

- Validate pricing policies against internal risk models.
- Review grades with unusually high or low pricing.
- Continuously refine risk-based interest rate strategies.

---

# Business Question 30

## Business Question

Which states have the highest lending exposure?

## Business Need

Geographic concentration is an important component of enterprise risk management. Identifying states with the highest outstanding balances helps monitor regional portfolio concentration.

## SQL Query

```sql
SELECT
    s.state,
    COUNT(*) AS total_loans,
    ROUND(SUM(f.balance),2) AS outstanding_balance
FROM fact_loan f
JOIN dim_state s
    ON f.state_key = s.state_key
GROUP BY s.state
ORDER BY outstanding_balance DESC
LIMIT 10;
```

## Business Insight

The analysis identifies the states contributing the largest outstanding balances. High regional concentration may increase exposure to localized economic downturns or market disruptions.

## Business Action

- Monitor economic conditions within high-exposure states.
- Diversify lending activities across additional geographic regions.
- Incorporate regional risk into future lending decisions.

---

# Business Question 31

## Business Question

Which loan grades generate the highest late fee collections?

## Business Need

Late fees provide an indirect measure of repayment delays. Comparing late fee collections across loan grades helps identify borrower segments experiencing repayment challenges.

## SQL Query

```sql
SELECT
    l.grade,
    ROUND(SUM(f.paid_late_fees),2) AS total_late_fees,
    COUNT(*) AS total_loans
FROM fact_loan f
JOIN dim_loan l
    ON f.loan_detail_key = l.loan_detail_key
GROUP BY l.grade
ORDER BY total_late_fees DESC;
```

## Business Insight

Loan grades generating larger late fee collections may indicate increased repayment delays. These findings support early identification of higher-risk borrower segments.

## Business Action

- Enhance collection strategies for higher-risk grades.
- Introduce proactive borrower communication before payment due dates.
- Review underwriting policies for grades with persistent repayment delays.

---

# Business Question 32

## Business Question

Which loan purposes are associated with the highest average outstanding balance per loan?

## Business Need

Average outstanding balance indicates the typical unpaid principal remaining within each lending category. This helps management identify loan purposes carrying greater financial exposure per borrower.

## SQL Query

```sql
SELECT
    p.loan_purpose,
    ROUND(AVG(f.balance),2) AS average_outstanding_balance,
    COUNT(*) AS total_loans
FROM fact_loan f
JOIN dim_purpose p
    ON f.purpose_key = p.purpose_key
GROUP BY p.loan_purpose
ORDER BY average_outstanding_balance DESC;
```

## Business Insight

The analysis highlights loan purposes with the largest average unpaid balances, enabling more focused monitoring of lending segments that retain greater financial exposure.

## Business Action

- Strengthen monitoring of high-balance lending categories.
- Periodically review repayment performance by loan purpose.
- Adjust lending limits where necessary to manage portfolio risk.

---

# Business Question 33

## Business Question

Which loan status categories represent the largest share of outstanding portfolio exposure?

## Business Need

Loan status provides an overview of portfolio health. Understanding outstanding balances across different loan statuses helps management identify where lending exposure is concentrated.

## SQL Query

```sql
SELECT
    l.loan_status,
    COUNT(*) AS total_loans,
    ROUND(SUM(f.balance),2) AS outstanding_balance
FROM fact_loan f
JOIN dim_loan l
    ON f.loan_detail_key = l.loan_detail_key
GROUP BY l.loan_status
ORDER BY outstanding_balance DESC;
```

## Business Insight

The analysis identifies loan status categories holding the largest outstanding balances, providing early visibility into portfolio segments requiring additional operational attention.

## Business Action

- Prioritize collection activities for higher-risk loan statuses.
- Monitor changes in portfolio health through regular reporting.
- Develop early warning indicators for deteriorating loan performance.

---

# Risk Analytics Summary

The Risk Analytics module evaluates the loan portfolio from a credit risk perspective by analyzing lending exposure across loan grades, borrowing purposes, geographic regions, pricing strategies, repayment behavior, and portfolio health. These analyses support proactive risk management, improve underwriting decisions, strengthen collection strategies, and enhance long-term portfolio stability. Together, they demonstrate the practical application of dimensional modeling and SQL in solving real-world financial risk management problems.

---

# Financial Analytics

Financial Analytics focuses on measuring the financial performance of the lending portfolio by evaluating revenue generation, principal recovery, repayment efficiency, and profitability across different loan segments. These analyses help financial institutions identify high-performing products, optimize pricing strategies, improve cash flow, and maximize long-term portfolio profitability.

---

# Business Question 34

## Business Question

Which loan purposes generate the highest interest income?

## Business Need

Interest income is the primary revenue source for lending institutions. Understanding which loan purposes generate the greatest interest revenue helps management prioritize profitable lending products and optimize future lending strategies.

## SQL Query

```sql
SELECT
    p.loan_purpose,
    COUNT(*) AS total_loans,
    ROUND(SUM(f.paid_interest),2) AS total_interest_income
FROM fact_loan f
JOIN dim_purpose p
    ON f.purpose_key = p.purpose_key
GROUP BY p.loan_purpose
ORDER BY total_interest_income DESC;
```

## Business Insight

The analysis identifies the borrowing purposes that contribute the highest interest revenue to the institution. These lending categories represent the most financially valuable products within the portfolio.

## Business Action

- Prioritize lending products with consistently high interest income.
- Expand marketing efforts for profitable loan purposes.
- Periodically review pricing strategies to maintain sustainable profitability.

---

# Business Question 35

## Business Question

Which loan grades generate the highest average interest income per loan?

## Business Need

Different credit grades produce different levels of profitability. Measuring average interest income by loan grade helps evaluate whether risk-adjusted returns align with the institution's lending strategy.

## SQL Query

```sql
SELECT
    l.grade,
    COUNT(*) AS total_loans,
    ROUND(AVG(f.paid_interest),2) AS average_interest_income
FROM fact_loan f
JOIN dim_loan l
    ON f.loan_detail_key = l.loan_detail_key
GROUP BY l.grade
ORDER BY average_interest_income DESC;
```

## Business Insight

Average interest income highlights which loan grades generate the strongest financial return on a per-loan basis. The results help assess the effectiveness of risk-based lending practices.

## Business Action

- Evaluate profitability across different credit grades.
- Balance higher returns against increased credit risk.
- Optimize lending strategies using risk-adjusted profitability metrics.

---

# Business Question 36

## Business Question

Which states contribute the highest interest revenue?

## Business Need

Regional profitability analysis helps financial institutions identify geographic markets generating the strongest financial returns and supports expansion planning.

## SQL Query

```sql
SELECT
    s.state,
    ROUND(SUM(f.paid_interest),2) AS total_interest_income,
    COUNT(*) AS total_loans
FROM fact_loan f
JOIN dim_state s
    ON f.state_key = s.state_key
GROUP BY s.state
ORDER BY total_interest_income DESC
LIMIT 10;
```

## Business Insight

The analysis identifies states contributing the highest interest income, providing valuable insights into the institution's most profitable geographic markets.

## Business Action

- Increase lending activities in high-performing regions.
- Evaluate market opportunities in profitable states.
- Compare profitability with regional credit risk before expansion.

---

# Business Question 37

## Business Question

Which loan purposes have the highest repayment efficiency?

## Business Need

Repayment efficiency measures how effectively borrowers repay the funded principal. Higher repayment efficiency improves liquidity, reduces financial risk, and strengthens portfolio performance.

## SQL Query

```sql
SELECT
    p.loan_purpose,
    ROUND(
        SUM(f.paid_principal) / SUM(f.loan_amount) * 100,
        2
    ) AS repayment_efficiency_percentage
FROM fact_loan f
JOIN dim_purpose p
    ON f.purpose_key = p.purpose_key
GROUP BY p.loan_purpose
ORDER BY repayment_efficiency_percentage DESC;
```

## Business Insight

The analysis identifies loan purposes where borrowers repay the largest proportion of principal. Strong repayment efficiency indicates healthier portfolio performance and improved cash flow.

## Business Action

- Promote lending products with consistently strong repayment performance.
- Investigate weaker repayment categories for operational improvements.
- Use repayment efficiency as an additional portfolio performance metric.

---

# Business Question 38

## Business Question

Which loan grades return the highest percentage of principal recovered?

## Business Need

Principal recovery is an important indicator of lending performance and portfolio sustainability. Comparing recovery across loan grades helps evaluate the effectiveness of credit risk management.

## SQL Query

```sql
SELECT
    l.grade,
    ROUND(
        SUM(f.paid_principal) / SUM(f.loan_amount) * 100,
        2
    ) AS principal_recovery_percentage
FROM fact_loan f
JOIN dim_loan l
    ON f.loan_detail_key = l.loan_detail_key
GROUP BY l.grade
ORDER BY principal_recovery_percentage DESC;
```

## Business Insight

The analysis compares principal recovery rates across loan grades, highlighting which credit segments recover funded capital most efficiently throughout the loan lifecycle.

## Business Action

- Monitor lower-performing credit grades closely.
- Improve underwriting practices where recovery rates are weaker.
- Incorporate recovery metrics into future lending decisions.

---

# Business Question 39

## Business Question

Which loan status categories contribute the highest interest revenue?

## Business Need

Understanding how interest revenue is distributed across loan statuses helps management evaluate portfolio health and improve financial forecasting.

## SQL Query

```sql
SELECT
    l.loan_status,
    COUNT(*) AS total_loans,
    ROUND(SUM(f.paid_interest),2) AS total_interest_income
FROM fact_loan f
JOIN dim_loan l
    ON f.loan_detail_key = l.loan_detail_key
GROUP BY l.loan_status
ORDER BY total_interest_income DESC;
```

## Business Insight

The analysis identifies loan status categories generating the largest share of interest income, providing insights into the financial contribution of different portfolio segments.

## Business Action

- Track revenue contribution by loan status regularly.
- Improve collection strategies for lower-performing loan statuses.
- Incorporate loan status trends into financial planning.

---

# Business Question 40

## Business Question

Which issue years generated the highest lifetime interest income?

## Business Need

Evaluating lending performance by loan origination year helps identify the strongest lending vintages and supports long-term portfolio evaluation.

## SQL Query

```sql
SELECT
    d.issue_year,
    COUNT(*) AS total_loans,
    ROUND(SUM(f.paid_interest),2) AS lifetime_interest_income
FROM fact_loan f
JOIN dim_date d
    ON f.date_key = d.date_key
GROUP BY d.issue_year
ORDER BY lifetime_interest_income DESC;
```

## Business Insight

The analysis identifies which loan origination years produced the highest cumulative interest income, enabling management to evaluate historical lending performance and portfolio quality.

## Business Action

- Study successful lending vintages to improve future lending strategies.
- Incorporate historical portfolio performance into financial forecasting.
- Use vintage analysis to support long-term profitability planning.

---

# Financial Analytics Summary

The Financial Analytics module evaluates the lending portfolio from a profitability and financial performance perspective. It measures interest income generation, repayment efficiency, principal recovery, regional profitability, and lending vintage performance. Together, these analyses provide a comprehensive view of how different loan segments contribute to revenue, cash flow, and long-term portfolio profitability. These insights support strategic financial planning, pricing optimization, product development, and sustainable portfolio growth.

---

# Credit History Analytics

This section analyzes borrowers' historical credit behavior using the **fact_loan** fact table and the **dim_credit_history** dimension. The analysis focuses on credit utilization, repayment history, delinquencies, bankruptcies, credit inquiries, and credit limits to evaluate borrower creditworthiness and lending risk.

---

# Business Question 41: How does credit utilization vary across loan grades?

## Business Need

Credit utilization is one of the strongest indicators of borrower financial health. Understanding utilization patterns across loan grades helps validate underwriting quality and identify borrowers who may be over-leveraged.

## SQL Query

```sql
SELECT
    l.grade,
    ROUND(AVG(ch.total_credit_utilized),2) AS avg_credit_utilized,
    ROUND(AVG(ch.total_credit_limit),2) AS avg_credit_limit,
    ROUND(
        AVG(ch.total_credit_utilized / NULLIF(ch.total_credit_limit,0) * 100),
        2
    ) AS avg_utilization_percentage
FROM fact_loan f
JOIN dim_loan l
    ON f.loan_detail_key = l.loan_detail_key
JOIN dim_credit_history ch
    ON f.credit_history_key = ch.credit_history_key
GROUP BY l.grade
ORDER BY avg_utilization_percentage DESC;
```

## Business Insight

Borrowers with higher credit utilization generally depend more heavily on existing credit facilities. Comparing utilization across loan grades helps determine whether lower grades consistently exhibit higher financial leverage.

## Business Action

- Monitor borrowers with excessive credit utilization.
- Consider utilization ratio as a significant underwriting feature.
- Introduce stricter lending policies for highly leveraged applicants.

---

# Business Question 42: Which loan purposes have borrowers with the highest average number of historical failed payments?

## Business Need

Past repayment behavior is one of the strongest predictors of future default risk. Identifying loan purposes associated with poor repayment history enables more effective credit risk assessment.

## SQL Query

```sql
SELECT
    p.loan_purpose,
    ROUND(AVG(ch.num_historical_failed_to_pay),2) AS avg_failed_payments,
    COUNT(*) AS total_loans
FROM fact_loan f
JOIN dim_purpose p
    ON f.purpose_key = p.purpose_key
JOIN dim_credit_history ch
    ON f.credit_history_key = ch.credit_history_key
GROUP BY p.loan_purpose
ORDER BY avg_failed_payments DESC;
```

## Business Insight

Certain loan purposes may consistently attract borrowers with weaker repayment histories. These trends help identify segments requiring closer credit evaluation.

## Business Action

- Apply additional credit checks for high-risk loan purposes.
- Adjust pricing or approval policies based on historical repayment performance.
- Continuously monitor repayment trends across loan categories.

---

# Business Question 43: Which states have borrowers with the highest average number of credit inquiries in the last 12 months?

## Business Need

Frequent credit inquiries often indicate increased borrowing activity. Regional analysis helps identify areas with stronger credit demand and potentially higher lending risk.

## SQL Query

```sql
SELECT
    s.state,
    ROUND(AVG(ch.inquiries_last_12m),2) AS avg_credit_inquiries,
    COUNT(*) AS total_loans
FROM fact_loan f
JOIN dim_state s
    ON f.state_key = s.state_key
JOIN dim_credit_history ch
    ON f.credit_history_key = ch.credit_history_key
GROUP BY s.state
ORDER BY avg_credit_inquiries DESC
LIMIT 10;
```

## Business Insight

States with higher inquiry activity indicate stronger borrowing demand and more frequent credit applications. These regions may require additional monitoring for portfolio quality.

## Business Action

- Track lending performance in high-inquiry states.
- Strengthen underwriting for regions with elevated borrowing activity.
- Combine inquiry trends with default rates for regional risk assessment.

---

# Business Question 44: How does account delinquency vary across loan grades?

## Business Need

Delinquency history directly reflects borrower repayment discipline. Comparing delinquency across loan grades helps validate credit grading effectiveness.

## SQL Query

```sql
SELECT
    l.grade,
    ROUND(AVG(ch.current_accounts_delinq),2) AS avg_current_delinquency,
    ROUND(AVG(ch.delinq_2y),2) AS avg_delinquency_last_2_years
FROM fact_loan f
JOIN dim_loan l
    ON f.loan_detail_key = l.loan_detail_key
JOIN dim_credit_history ch
    ON f.credit_history_key = ch.credit_history_key
GROUP BY l.grade
ORDER BY avg_current_delinquency DESC;
```

## Business Insight

Higher delinquency levels indicate weaker borrower repayment behavior. Comparing historical and current delinquencies helps evaluate whether loan grades accurately reflect borrower risk.

## Business Action

- Increase monitoring for borrowers with delinquent accounts.
- Incorporate delinquency metrics into risk scoring models.
- Periodically review underwriting criteria by loan grade.

---

# Business Question 45: Which loan purposes are associated with the highest average total credit limit?

## Business Need

Credit limits provide insight into borrower financial capacity. Understanding which loan purposes attract borrowers with stronger credit profiles supports strategic lending decisions.

## SQL Query

```sql
SELECT
    p.loan_purpose,
    ROUND(AVG(ch.total_credit_limit),2) AS avg_credit_limit,
    ROUND(AVG(ch.total_credit_lines),2) AS avg_credit_lines
FROM fact_loan f
JOIN dim_purpose p
    ON f.purpose_key = p.purpose_key
JOIN dim_credit_history ch
    ON f.credit_history_key = ch.credit_history_key
GROUP BY p.loan_purpose
ORDER BY avg_credit_limit DESC;
```

## Business Insight

Borrowers requesting certain loan purposes may possess significantly larger credit limits, indicating stronger borrowing capacity and established credit relationships.

## Business Action

- Develop premium lending products for financially stronger customer segments.
- Combine credit limit information with income and repayment behavior.
- Improve customer segmentation based on borrowing capacity.

---

# Business Question 46: Which loan grades have borrowers with the longest credit history?

## Business Need

Length of credit history is a key component of creditworthiness. Evaluating borrower experience across loan grades helps validate lending policies.

## SQL Query

```sql
SELECT
    l.grade,
    MIN(ch.earliest_credit_line) AS oldest_credit_line,
    COUNT(*) AS total_loans
FROM fact_loan f
JOIN dim_loan l
    ON f.loan_detail_key = l.loan_detail_key
JOIN dim_credit_history ch
    ON f.credit_history_key = ch.credit_history_key
GROUP BY l.grade
ORDER BY oldest_credit_line;
```

## Business Insight

Borrowers with longer credit histories generally demonstrate more established financial behavior. Comparing credit history length across loan grades helps confirm underwriting consistency.

## Business Action

- Reward experienced borrowers with competitive loan offerings.
- Include credit history length in internal credit scoring models.
- Continue monitoring new borrowers with limited credit histories.

---

# Business Question 47: Which loan grades have the highest percentage of borrowers with previous bankruptcies?

## Business Need

Bankruptcy history represents a significant credit risk indicator. Measuring bankruptcy prevalence across loan grades helps assess portfolio quality and underwriting effectiveness.

## SQL Query

```sql
SELECT
    l.grade,
    COUNT(*) AS total_loans,
    SUM(CASE WHEN ch.public_record_bankrupt > 0 THEN 1 ELSE 0 END) AS bankrupt_borrowers,
    ROUND(
        SUM(CASE WHEN ch.public_record_bankrupt > 0 THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS bankruptcy_percentage
FROM fact_loan f
JOIN dim_loan l
    ON f.loan_detail_key = l.loan_detail_key
JOIN dim_credit_history ch
    ON f.credit_history_key = ch.credit_history_key
GROUP BY l.grade
ORDER BY bankruptcy_percentage DESC;
```

## Business Insight

Loan grades with higher bankruptcy percentages indicate greater borrower risk. This analysis helps validate whether lending policies appropriately classify borrowers according to historical financial distress.

## Business Action

- Introduce stricter underwriting for applicants with bankruptcy records.
- Continuously monitor bankruptcy trends across loan grades.
- Use bankruptcy history as a major feature in credit risk models.

---

# Advanced SQL Analytics

This section demonstrates advanced SQL techniques applied to real-world lending analytics using the star schema. The objective is to showcase advanced SQL skills such as Common Table Expressions (CTEs), Window Functions, Ranking Functions, Analytical Functions, and Subqueries while solving practical business problems. These analyses simulate enterprise-level reporting used by financial institutions for strategic decision-making.

---

# Business Question 48: Which loan purposes contribute the highest share of the total loan portfolio?

## Business Need

Management needs to understand how the overall lending portfolio is distributed across different loan purposes. Measuring portfolio concentration helps identify overexposure to specific loan categories and supports strategic lending diversification.

## SQL Query

```sql
WITH purpose_summary AS (
    SELECT
        p.loan_purpose,
        SUM(f.loan_amount) AS total_loan_amount
    FROM fact_loan f
    JOIN dim_purpose p
        ON f.purpose_key = p.purpose_key
    GROUP BY p.loan_purpose
)

SELECT
    loan_purpose,
    total_loan_amount,
    ROUND(
        total_loan_amount * 100 /
        SUM(total_loan_amount) OVER(),
        2
    ) AS portfolio_share_percentage
FROM purpose_summary
ORDER BY portfolio_share_percentage DESC;
```

## Business Insight

The analysis identifies the loan purposes contributing the largest percentage of the institution's total lending portfolio. High concentration in a few loan purposes may increase portfolio risk if economic conditions negatively affect those sectors.

## Business Action

- Monitor concentration limits for dominant loan purposes.
- Diversify lending across multiple loan categories.
- Adjust lending strategies to balance portfolio exposure.

---

# Business Question 49: Which states rank highest by total funded loan amount?

## Business Need

Regional lending performance helps management identify high-performing markets and evaluate future expansion opportunities.

## SQL Query

```sql
SELECT
    s.state,
    SUM(f.loan_amount) AS total_funded_amount,
    DENSE_RANK() OVER(
        ORDER BY SUM(f.loan_amount) DESC
    ) AS state_rank
FROM fact_loan f
JOIN dim_state s
    ON f.state_key = s.state_key
GROUP BY s.state
ORDER BY state_rank;
```

## Business Insight

The ranking identifies the states generating the largest loan portfolios. These regions represent the institution's strongest lending markets and provide valuable insights for regional resource allocation.

## Business Action

- Expand marketing efforts in top-performing states.
- Investigate low-performing regions for growth opportunities.
- Allocate branch resources based on lending demand.

---

# Business Question 50: Which loan grades generate the highest average interest income per borrower?

## Business Need

Understanding profitability by loan grade enables financial institutions to balance revenue generation with lending risk.

## SQL Query

```sql
SELECT
    l.grade,
    ROUND(AVG(f.paid_interest),2) AS avg_interest_income,
    RANK() OVER(
        ORDER BY AVG(f.paid_interest) DESC
    ) AS profitability_rank
FROM fact_loan f
JOIN dim_loan l
    ON f.loan_detail_key = l.loan_detail_key
GROUP BY l.grade
ORDER BY profitability_rank;
```

## Business Insight

The results show which credit grades contribute the highest average interest income. Higher-risk borrowers often generate greater interest revenue, but profitability should always be evaluated alongside default risk.

## Business Action

- Balance high-interest lending with credit risk controls.
- Optimize pricing strategies across loan grades.
- Continuously monitor profitability versus default performance.

---

# Business Question 51: Which loan purposes have above-average funded loan amounts?

## Business Need

Business managers need to identify loan categories receiving larger-than-average funding to understand customer financing preferences.

## SQL Query

```sql
SELECT
    p.loan_purpose,
    ROUND(AVG(f.loan_amount),2) AS avg_loan_amount
FROM fact_loan f
JOIN dim_purpose p
    ON f.purpose_key = p.purpose_key
GROUP BY p.loan_purpose
HAVING AVG(f.loan_amount) >
(
    SELECT AVG(loan_amount)
    FROM fact_loan
)
ORDER BY avg_loan_amount DESC;
```

## Business Insight

Certain loan purposes consistently receive funding above the portfolio average. These categories often represent premium lending opportunities or specialized financing requirements.

## Business Action

- Develop specialized products for high-value loan purposes.
- Monitor risk associated with larger funded loans.
- Improve underwriting policies for high-value lending segments.

---

# Business Question 52: Which borrowers belong to the top 10% of loan amounts?

## Business Need

Customer segmentation based on loan size helps identify high-value borrowers and supports relationship management strategies.

## SQL Query

```sql
SELECT
    borrower_key,
    loan_amount,
    NTILE(10) OVER(
        ORDER BY loan_amount DESC
    ) AS loan_decile
FROM fact_loan
ORDER BY loan_amount DESC;
```

## Business Insight

Borrowers in the highest loan decile represent the institution's premium lending segment. These customers require closer monitoring due to their significant contribution to portfolio exposure.

## Business Action

- Develop premium relationship management programs.
- Monitor large borrowers more frequently.
- Apply enhanced risk assessment for high-value loans.

---

# Business Question 53: How does average loan amount compare with the previous loan grade?

## Business Need

Management needs to verify whether loan amounts increase consistently across credit grades and whether lending policies align with the institution's credit strategy.

## SQL Query

```sql
WITH grade_summary AS
(
    SELECT
        l.grade,
        ROUND(AVG(f.loan_amount),2) AS avg_loan_amount
    FROM fact_loan f
    JOIN dim_loan l
        ON f.loan_detail_key = l.loan_detail_key
    GROUP BY l.grade
)

SELECT
    grade,
    avg_loan_amount,
    LAG(avg_loan_amount)
        OVER(ORDER BY grade) AS previous_grade_avg,
    avg_loan_amount -
    LAG(avg_loan_amount)
        OVER(ORDER BY grade) AS difference
FROM grade_summary;
```

## Business Insight

The comparison highlights whether average funded loan amounts change consistently between adjacent credit grades. Significant deviations may indicate inconsistencies in lending policy.

## Business Action

- Review lending policies across credit grades.
- Ensure loan approval strategies align with risk appetite.
- Standardize underwriting practices where necessary.

---

# Business Question 54: Which states have loan portfolios above the national average portfolio size?

## Business Need

Management requires benchmarking of regional loan portfolios to identify markets outperforming the national average.

## SQL Query

```sql
WITH state_portfolio AS
(
    SELECT
        s.state,
        SUM(f.loan_amount) AS portfolio_amount
    FROM fact_loan f
    JOIN dim_state s
        ON f.state_key = s.state_key
    GROUP BY s.state
)

SELECT
    state,
    portfolio_amount
FROM state_portfolio
WHERE portfolio_amount >
(
    SELECT AVG(portfolio_amount)
    FROM state_portfolio
)
ORDER BY portfolio_amount DESC;
```

## Business Insight

States with above-average portfolio values represent the institution's strongest lending regions. These markets contribute significantly to business growth and revenue generation.

## Business Action

- Prioritize investment in high-performing states.
- Replicate successful lending strategies in emerging markets.
- Use regional performance benchmarks for future expansion planning.

---

## Advanced SQL Skills Demonstrated

| Business Question | SQL Concept Demonstrated |
|-------------------|--------------------------|
| Q48 | Common Table Expression (CTE), Window Function (`SUM() OVER`) |
| Q49 | `DENSE_RANK()` |
| Q50 | `RANK()` |
| Q51 | `HAVING` with Subquery |
| Q52 | `NTILE()` |
| Q53 | `LAG()` Window Function |
| Q54 | CTE with Aggregate Comparison |

---

**Module Summary**

The Advanced SQL Analytics module demonstrates enterprise-level analytical SQL techniques frequently used in banking, financial services, and large-scale business intelligence projects. Unlike descriptive reporting, these analyses leverage window functions, ranking functions, Common Table Expressions (CTEs), and analytical comparisons to answer complex business questions. This module showcases advanced SQL proficiency expected from data analysts working with modern data warehouse environments and strengthens the overall project portfolio by highlighting practical business applications of advanced SQL concepts.

---

# SQL Business Analytics Summary

The SQL Business Analytics phase consisted of seven analytics modules designed to solve real-world banking business problems using a dimensional data warehouse.

| Analytics Module | Questions |
|------------------|----------:|
| Executive Analytics | 1 – 10 |
| Portfolio Analytics | 11 – 20 |
| Borrower Analytics | 21 – 26 |
| Risk Analytics | 27 – 33 |
| Financial Analytics | 34 – 40 |
| Credit History Analytics | 41 – 47 |
| Advanced SQL Analytics | 48 – 54 |

---

# Key SQL Concepts Demonstrated

Throughout this project, the following SQL techniques were applied:

- Star Schema Joins
- Aggregate Functions
- GROUP BY and HAVING
- Common Table Expressions (CTEs)
- Subqueries
- Window Functions
- DENSE_RANK()
- RANK()
- NTILE()
- LAG()
- Analytical Percentage Calculations
- Multi-dimensional Business Reporting
- Banking Portfolio Analysis
- Credit Risk Analysis
- Financial Performance Analysis

---

# Project Outcome

This SQL Business Analytics project demonstrates how a dimensional data warehouse can be leveraged to solve business problems across multiple functional areas of a banking institution. The project combines business thinking with advanced SQL techniques to generate actionable insights for executives, portfolio managers, risk analysts, and financial decision-makers.

By completing all **54 business questions**, this project showcases proficiency in:

- Writing production-quality SQL queries
- Applying advanced analytical SQL functions
- Designing business-focused reporting solutions
- Working with Star Schema data models
- Transforming raw banking data into strategic business insights

This concludes the SQL Business Analytics phase of the Banking Loan Analytics Project.