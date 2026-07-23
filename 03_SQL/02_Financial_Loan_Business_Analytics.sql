-- =====================================================
-- Financial Loan Analytics Project
-- =====================================================

-- =====================================================
-- Financial Loan Business Analytics
-- =====================================================

USE financial_loan_warehouse;

-- =====================================================
-- Executive Business Analytics
-- =====================================================

# Question 1
# What is the overall financial health of the loan portfolio?

SELECT
    COUNT(*) AS total_loans,
    ROUND(SUM(loan_amount),2) AS total_funded_amount,
    ROUND(SUM(paid_total),2) AS total_amount_recovered,
    ROUND(SUM(loan_amount - paid_principal),2) AS outstanding_principal,
    ROUND((SUM(paid_total) / SUM(loan_amount)) * 100,2) AS recovery_rate
FROM fact_loan;

-- Business Insight
-- This provides an executive snapshot of the lending portfolio. Executives can immediately evaluate how much capital has been deployed, recovered, and remains outstanding to assess overall portfolio health.


# Question 2
# Which loan purposes receive the highest amount of funding?

SELECT
    p.loan_purpose,
    COUNT(*) AS total_loans,
    ROUND(SUM(f.loan_amount),2) AS total_funding,
    ROUND(AVG(f.loan_amount),2) AS average_loan_amount
FROM fact_loan f
JOIN dim_purpose p 
ON f.purpose_key = p.purpose_key
GROUP BY p.loan_purpose
ORDER BY total_funding DESC;

-- Business Insight
-- This identifies where capital is concentrated. Large exposure to a single loan purpose may increase portfolio risk if that segment experiences economic stress.


# Question 3
# Which state receive the highest total loan funding?

SELECT
    s.state,
    COUNT(*) AS total_loans,
    ROUND(SUM(f.loan_amount),2) AS total_funding,
    ROUND(AVG(f.loan_amount),2) AS average_loan
FROM fact_loan f
JOIN dim_state s 
ON f.state_key = s.state_key
GROUP BY s.state
ORDER BY total_funding DESC;

-- Business Insight
-- Geographic lending distribution highlights regional market penetration. Management can identify high-growth markets as well as regions where lending exposure is becoming concentrated.


# Question 4
# How is the loan portfolio distributed across credit grades?

SELECT
    l.grade,
    COUNT(*) AS total_loans,
    ROUND(SUM(f.loan_amount),2) AS total_funding,
    ROUND(AVG(l.interest_rate),2) AS average_interest_rate
FROM fact_loan f
JOIN dim_loan l 
ON f.loan_detail_key = l.loan_detail_key
GROUP BY l.grade
ORDER BY total_funding DESC;

-- Business Insight
-- Credit grade distribution reveals the institution's overall lending strategy. Excessive concentration in lower grades may improve returns but also increases default risk.


# Question 5
# How has the loan funding changed over time?

SELECT
    d.issue_year,
    COUNT(*) AS loans_issued,
    ROUND(SUM(f.loan_amount),2) AS total_funding
FROM fact_loan f
JOIN dim_date d 
ON f.date_key = d.date_key
GROUP BY d.issue_year
ORDER BY d.issue_year;

-- Business Insight
-- Tracking funding by year helps executives evaluate business growth trends, lending expansion, and changes in market demand over time.


# Question 6
# What is the distribution of loans by current loan status?

SELECT
    l.loan_status,
    COUNT(*) AS total_loans,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM fact_loan),
        2
    ) AS portfolio_percentage
FROM fact_loan f
JOIN dim_loan l 
ON f.loan_detail_key = l.loan_detail_key
GROUP BY l.loan_status
ORDER BY total_loans DESC;

-- Business Insight
-- Loan status reflects overall portfolio quality. A higher proportion of fully paid loans indicates strong performance, while growth in charged-off or late loans signals increasing credit risk.


# Question 7 
# How does funding vary be income verification status?

SELECT
    b.verified_income,
    COUNT(*) AS total_loans,
    ROUND(SUM(f.loan_amount),2) AS total_funding,
    ROUND(AVG(f.loan_amount),2) AS average_loan
FROM fact_loan f
JOIN dim_borrower b 
ON f.borrower_key = b.borrower_key
GROUP BY b.verified_income
ORDER BY total_funding DESC;

-- Business Insight
-- Income verification plays a critical role in underwriting quality. This analysis helps assess whether lending is appropriately concentrated among verified borrowers.


# Question 8
# Which loan terms account for the largest lending volume?

SELECT
    l.term,
    COUNT(*) AS total_loans,
    ROUND(SUM(f.loan_amount),2) AS total_funding,
    ROUND(AVG(f.loan_amount),2) AS average_loan
FROM fact_loan f
JOIN dim_loan l 
ON f.loan_detail_key = l.loan_detail_key
GROUP BY l.term
ORDER BY total_funding DESC;

-- Business Insight
-- Understanding the mix of loan terms helps management evaluate portfolio duration. Longer-term loans generate sustained interest income but also expose the institution to higher long-term credit risk.


# Question 9
# Which months consistently record the highest lending activity?

SELECT
    d.month_name,
    COUNT(*) AS total_loans,
    ROUND(SUM(f.loan_amount),2) AS total_funding
FROM fact_loan f
JOIN dim_date d 
ON f.date_key = d.date_key
GROUP BY
    d.month_number,
    d.month_name
ORDER BY d.month_number;

-- Business Insight
-- Monthly funding trends reveal seasonal borrowing patterns. These insights support staffing, marketing campaigns, and liquidity planning throughout the year.


# Question 10
# Which loan grade generates the highest interest income?

SELECT
    l.grade,
    ROUND(SUM(f.paid_interest),2) AS total_interest_received,
    ROUND(AVG(l.interest_rate),2) AS average_interest_rate
FROM fact_loan f
JOIN dim_loan l 
ON f.loan_detail_key = l.loan_detail_key
GROUP BY l.grade
ORDER BY total_interest_received DESC;

-- Business Insight
-- Higher-risk grades often generate more interest revenue but also carry greater credit risk. Comparing interest income across grades helps balance profitability with portfolio quality.



-- =====================================================
-- Portfolio Analytics
-- =====================================================

# Question 11
# Which loan purposes have the highest outstanding principal?

SELECT
    p.loan_purpose,
    COUNT(*) AS total_loans,
    ROUND(SUM(f.loan_amount - f.paid_principal),2) AS outstanding_principal
FROM fact_loan f
JOIN dim_purpose p
    ON f.purpose_key = p.purpose_key
GROUP BY p.loan_purpose
ORDER BY outstanding_principal DESC;

-- Business Insight
-- Outstanding principal highlights where the institution still has capital at risk. Loan purposes with large unpaid balances require continuous monitoring to minimize future credit losses.


# Question 12
# Which credit grades contribute the largest outstanding loan balance?

SELECT
    l.grade,
    COUNT(*) AS total_loans,
    ROUND(SUM(f.loan_amount - f.paid_principal),2) AS outstanding_balance
FROM fact_loan f
JOIN dim_loan l
    ON f.loan_detail_key = l.loan_detail_key
GROUP BY l.grade
ORDER BY outstanding_balance DESC;

-- Business Insight
-- Higher outstanding balances within specific credit grades indicate greater capital exposure. Portfolio managers should ensure these grades remain within acceptable risk limits.


# Question 13
# Which states have the highest outstanding portfolio value?

SELECT
    s.state,
    COUNT(*) AS total_loans,
    ROUND(SUM(f.loan_amount - f.paid_principal),2) AS outstanding_balance
FROM fact_loan f
JOIN dim_state s
    ON f.state_key = s.state_key
GROUP BY s.state
ORDER BY outstanding_balance DESC;

-- Business Insight
-- Regional exposure analysis helps identify states with large concentrations of unpaid loans. Geographic diversification reduces the impact of localized economic downturns.


# Question 14
# Which loan terms generate the highest interest income?

SELECT
    l.term,
    ROUND(SUM(f.paid_interest),2) AS interest_income,
    ROUND(AVG(f.paid_interest),2) AS average_interest
FROM fact_loan f
JOIN dim_loan l
    ON f.loan_detail_key = l.loan_detail_key
GROUP BY l.term
ORDER BY interest_income DESC;

-- Business Insight
-- Comparing interest income by loan term helps evaluate profitability across short-term and long-term lending strategies.


# Question 15
# What is the average loan amount by loan purpose?

SELECT
    p.loan_purpose,
    ROUND(AVG(f.loan_amount),2) AS average_loan_amount
FROM fact_loan f
JOIN dim_purpose p
    ON f.purpose_key = p.purpose_key
GROUP BY p.loan_purpose
ORDER BY average_loan_amount DESC;

-- Business Insight
-- Average loan size reveals which lending segments require larger capital commitments. Larger average loans often represent greater financial exposure per borrower.


# Question 16
# Which credit grades generate the highest average interest income per loan?

SELECT
    l.grade,
    ROUND(AVG(f.paid_interest),2) AS average_interest_received
FROM fact_loan f
JOIN dim_loan l
    ON f.loan_detail_key = l.loan_detail_key
GROUP BY l.grade
ORDER BY average_interest_received DESC;

-- Business Insight
-- Average interest income by grade measures revenue generation efficiency. High returns should always be evaluated alongside potential default risk.


# Question 17
# How is the outstanding loan portfolio distributed across loan terms?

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

-- Business Insight
-- This analysis measures portfolio concentration by repayment term. A heavy concentration in long-term loans increases exposure to economic uncertainty over time.


# Question 18
# Which issue years contributed the highest loan funding?

SELECT
    d.issue_year,
    COUNT(*) AS total_loans,
    ROUND(SUM(f.loan_amount),2) AS total_funding
FROM fact_loan f
JOIN dim_date d
    ON f.date_key = d.date_key
GROUP BY d.issue_year
ORDER BY total_funding DESC;

-- Business Insight
-- Annual funding trends highlight years of strong lending activity. Comparing funding volumes helps evaluate business growth and changing market conditions.


# Question 19
# Which loan purposes generate the highest interest income?

SELECT
    p.loan_purpose,
    ROUND(SUM(f.paid_interest),2) AS total_interest_income
FROM fact_loan f
JOIN dim_purpose p
    ON f.purpose_key = p.purpose_key
GROUP BY p.loan_purpose
ORDER BY total_interest_income DESC;

-- Business Insight
-- Some lending purposes contribute significantly more interest revenue than others. Understanding these patterns supports decisions on product strategy and pricing.


# Question 20
# Which states contribute the highest interest income?

SELECT
    s.state,
    ROUND(SUM(f.paid_interest),2) AS total_interest_income
FROM fact_loan f
JOIN dim_state s
    ON f.state_key = s.state_key
GROUP BY s.state
ORDER BY total_interest_income DESC;

-- Business Insight
-- Geographic profitability analysis identifies regions that generate the strongest financial returns. These markets may represent opportunities for controlled business expansion.



-- =====================================================
-- Borrower Analytics
-- =====================================================

# Question 21
# Which homeownership segments receive the highest loan funding?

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

-- Business Insight
-- Borrowers with different homeownership statuses exhibit different borrowing patterns. Understanding these funding distributions helps identify customer segments that drive lending volume.


# Question 22
# Which verified income category receives the highest average loan amount?

SELECT
    b.verified_income,
    COUNT(*) AS total_loans,
    ROUND(AVG(f.loan_amount),2) AS average_loan_amount
FROM fact_loan f
JOIN dim_borrower b
    ON f.borrower_key = b.borrower_key
GROUP BY b.verified_income
ORDER BY average_loan_amount DESC;

-- Business Insight
-- Verified borrowers often qualify for different loan amounts compared with unverified borrowers. This analysis helps evaluate whether underwriting policies are applied consistently.


# Question 23
# Which application type contributes the largest lending volume?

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

-- Business Insight
-- Comparing funding across application types reveals borrower preferences and supports the design of lending products tailored to individual and joint applicants.


# Question 24
# Which borrower segments generate the highest interest revenue?

SELECT
    b.homeownership,
    ROUND(SUM(f.paid_interest),2) AS total_interest_income
FROM fact_loan f
JOIN dim_borrower b
    ON f.borrower_key = b.borrower_key
GROUP BY b.homeownership
ORDER BY total_interest_income DESC;

-- Business Insight
-- Some borrower segments contribute significantly more interest income than others. Identifying these segments helps prioritize profitable customer groups while balancing credit risk.


# Question 25
# Which verified income group has the highest outstanding principal balance?

SELECT
    b.verified_income,
    COUNT(*) AS total_loans,
    ROUND(SUM(f.balance),2) AS outstanding_balance
FROM fact_loan f
JOIN dim_borrower b
    ON f.borrower_key = b.borrower_key
GROUP BY b.verified_income
ORDER BY outstanding_balance DESC;

-- Business Insight
-- Outstanding balances by verification status indicate where the institution's capital remains exposed. This helps lending teams monitor repayment risk across underwriting categories.


# Question 26
# Which application type generates the highest average interest income per loan?

SELECT
    b.application_type,
    ROUND(AVG(f.paid_interest),2) AS average_interest_income,
    COUNT(*) AS total_loans
FROM fact_loan f
JOIN dim_borrower b
    ON f.borrower_key = b.borrower_key
GROUP BY b.application_type
ORDER BY average_interest_income DESC;

-- Business Insight
-- Average interest income by application type highlights which lending segment provides stronger profitability on a per-loan basis and can support future product strategy.



-- =====================================================
-- Risk Analytics
-- =====================================================

# Question 27
# Which loan grades have the highest outstanding portfolio exposure?

SELECT
    l.grade,
    COUNT(*) AS total_loans,
    ROUND(SUM(f.balance),2) AS outstanding_balance
FROM fact_loan f
JOIN dim_loan l
    ON f.loan_detail_key = l.loan_detail_key
GROUP BY l.grade
ORDER BY outstanding_balance DESC;

-- Business Insight
-- Outstanding balances represent capital currently at risk. Identifying loan grades with the highest exposure helps management prioritize portfolio monitoring and capital allocation.


# Question 28
# Which loan purposes have the highest outstanding loan balances?

SELECT
    p.loan_purpose,
    COUNT(*) AS total_loans,
    ROUND(SUM(f.balance),2) AS outstanding_balance
FROM fact_loan f
JOIN dim_purpose p
    ON f.purpose_key = p.purpose_key
GROUP BY p.loan_purpose
ORDER BY outstanding_balance DESC;

-- Business Insight
-- Some borrowing purposes naturally create larger outstanding balances than others. This analysis identifies business segments contributing the greatest lending exposure.


# Question 28
# How does average interest rate vary across loan grades?

SELECT
    l.grade,
    ROUND(AVG(l.interest_rate),2) AS average_interest_rate,
    COUNT(*) AS total_loans
FROM fact_loan f
JOIN dim_loan l
    ON f.loan_detail_key = l.loan_detail_key
GROUP BY l.grade
ORDER BY average_interest_rate DESC;

-- Business Insight
-- Higher-risk loan grades generally carry higher interest rates. Comparing pricing across grades validates whether the institution's risk-based pricing strategy is consistent.


# Question 30
# Which states have the highest lending exposure?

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

-- Business Insight
-- Geographic concentration is an important component of portfolio risk. Large outstanding balances concentrated in a few states may increase regional credit exposure.


# Question 31
# Which loan grades generate the highest late fee collections?

SELECT
    l.grade,
    ROUND(SUM(f.paid_late_fees),2) AS total_late_fees,
    COUNT(*) AS total_loans
FROM fact_loan f
JOIN dim_loan l
    ON f.loan_detail_key = l.loan_detail_key
GROUP BY l.grade
ORDER BY total_late_fees DESC;

-- Business Insight
-- Late fee collections provide an indirect indicator of repayment delays. Comparing grades helps identify borrower segments requiring stronger repayment monitoring.


# Question 32
# Which loan purposes are associated with the highest average outstanding balance per loan?

SELECT
    p.loan_purpose,
    ROUND(AVG(f.balance),2) AS average_outstanding_balance,
    COUNT(*) AS total_loans
FROM fact_loan f
JOIN dim_purpose p
    ON f.purpose_key = p.purpose_key
GROUP BY p.loan_purpose
ORDER BY average_outstanding_balance DESC;

-- Business Insight
-- Average outstanding balance highlights which lending purposes retain the largest unpaid principal per loan. These segments deserve additional monitoring from a portfolio risk perspective.


# Question 33
# Which loan status categories represent the largest share of outstanding exposure?

SELECT
    l.loan_status,
    COUNT(*) AS total_loans,
    ROUND(SUM(f.balance),2) AS outstanding_balance
FROM fact_loan f
JOIN dim_loan l
    ON f.loan_detail_key = l.loan_detail_key
GROUP BY l.loan_status
ORDER BY outstanding_balance DESC;

-- Business Insight
-- Monitoring outstanding balances by loan status helps identify where portfolio exposure is concentrated. This supports proactive collection strategies and early risk management.



-- =====================================================
-- Financial Analytics
-- =====================================================

# Question 34
# Which loan purposes generate the highest interest income?

SELECT
    p.loan_purpose,
    COUNT(*) AS total_loans,
    ROUND(SUM(f.paid_interest),2) AS total_interest_income
FROM fact_loan f
JOIN dim_purpose p
    ON f.purpose_key = p.purpose_key
GROUP BY p.loan_purpose
ORDER BY total_interest_income DESC;

-- Business Insight
-- Different borrowing purposes contribute differently to the institution's revenue. Identifying the most profitable loan purposes helps optimize product strategy and lending priorities.


# Question 35
# Which loan grades generate the highest average interest income per loan?

SELECT
    l.grade,
    COUNT(*) AS total_loans,
    ROUND(AVG(f.paid_interest),2) AS average_interest_income
FROM fact_loan f
JOIN dim_loan l
    ON f.loan_detail_key = l.loan_detail_key
GROUP BY l.grade
ORDER BY average_interest_income DESC;

-- Business Insight
-- Average interest income highlights which credit grades produce stronger revenue on a per-loan basis. This supports evaluation of risk-adjusted profitability.


# Question 36
# Which states contribute the highest interest revenue?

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

-- Business Insight
-- Some geographic markets contribute substantially more interest income than others. Understanding regional profitability helps guide future lending expansion.


# Question 37
# Which loan purposes have the highest repayment efficiency?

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

-- Business Insight
-- Repayment efficiency measures how much of the funded principal has already been recovered. Higher values indicate stronger repayment performance and healthier cash flow.


# Question 38
# Which loan grades return the highest percentage of principal recovered?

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

-- Business Insight
-- Comparing principal recovery across credit grades helps evaluate whether higher-risk loans recover principal at similar rates to lower-risk loans.


# Question 39
# Which loan statuses contribute the highest interest revenue?

SELECT
    l.loan_status,
    COUNT(*) AS total_loans,
    ROUND(SUM(f.paid_interest),2) AS total_interest_income
FROM fact_loan f
JOIN dim_loan l
    ON f.loan_detail_key = l.loan_detail_key
GROUP BY l.loan_status
ORDER BY total_interest_income DESC;

-- Business Insight
-- Revenue generated by different loan statuses provides insight into the financial health of the portfolio and supports revenue forecasting.


# Question 40
# Which issue years generated the highest lifetime interest income?

SELECT
    d.issue_year,
    COUNT(*) AS total_loans,
    ROUND(SUM(f.paid_interest),2) AS lifetime_interest_income
FROM fact_loan f
JOIN dim_date d
    ON f.date_key = d.date_key
GROUP BY d.issue_year
ORDER BY lifetime_interest_income DESC;

-- Business Insight
-- Evaluating interest income by origination year helps identify the strongest lending vintages and supports long-term portfolio performance analysis.



-- =====================================================
-- Credit Analytics
-- =====================================================

# Question 41
# How does credit utilization vary across loan grades?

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

-- Business Insight
-- Borrowers with higher credit utilization generally rely more heavily on existing credit. Comparing utilization across loan grades helps evaluate whether lower credit grades exhibit greater dependence on revolving credit.


# Question 42
# Which loan purposes have borrowers with the highest average number of historical failed payments?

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

-- Business Insight
-- Historical repayment behavior is one of the strongest indicators of future credit risk. This analysis identifies loan purposes associated with borrowers who have weaker repayment histories.


# Question 43
# Which states have borrowers with the highest average number of credit inquiries in the last 12 months?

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

-- Business Insight
-- Frequent credit inquiries often indicate active borrowing behavior. Identifying states with higher inquiry levels helps understand regional borrowing patterns and potential credit demand.


# Question 44
# How does account delinquency vary across loan grades?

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

-- Business Insight
-- Comparing current and historical delinquencies across credit grades provides insight into underwriting quality and borrower repayment behavior.


# Question 45
# Which loan purposes are associated with the highest average total credit limit?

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

-- Business Insight
-- Borrowers with higher credit limits generally have stronger credit profiles. This analysis helps determine which loan purposes attract financially stronger customers.


# Question 46
# Which loan grades have borrowers with the longest credit history?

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

-- Business Insight
-- Length of credit history is a key underwriting factor. Loan grades associated with longer-established credit histories generally represent more experienced borrowers.


# Question 47
# Which loan grades have the highest percentage of borrowers with previous bankruptcies?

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

-- Business Insight
-- Previous bankruptcies are an important credit risk indicator. Measuring bankruptcy prevalence across loan grades helps validate whether credit grading aligns with borrower credit history.



-- =====================================================
-- Advanced SQL Analytics
-- =====================================================

# Question 48
# Which loan purposes contribute the highest share of the total loan portfolio?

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

-- Business Insight
-- This identifies which loan purposes dominate the lending portfolio. Understanding portfolio concentration helps management assess diversification and lending strategy.


# Question 49
# Which states rank highest by total funded loan amount?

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

-- Business Insight
-- Ranking states by funded amount highlights the institution's strongest lending markets and supports regional expansion planning.


# Question 50
# Which loan grades generate the highest average interest income per borrower?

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

-- Business Insight
-- Comparing average interest income across loan grades helps identify the most profitable customer segments while balancing profitability against lending risk.


# Question 51
# Which loan purposes have above-average funded loan amounts?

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

-- Business Insight
-- This analysis identifies loan categories receiving significantly larger loans than the overall portfolio average, helping prioritize high-value lending segments.


# Question 52
# Which borrowers belong to the top 10% of loan amounts?

SELECT
    borrower_key,
    loan_amount,
    NTILE(10) OVER(
        ORDER BY loan_amount DESC
    ) AS loan_decile
FROM fact_loan
ORDER BY loan_amount DESC;

-- Business Insight
-- Segmenting borrowers into deciles allows analysts to identify premium customers and evaluate concentration among the largest loans.


# Question 53
# How does average loan amount compare with the previous loan grade?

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

-- Business Insight
-- Comparing adjacent loan grades helps validate whether lending amounts increase or decrease consistently across the institution's grading policy.


# Question 54
# Which states have loan portfolios above the national average portfolio size?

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

-- Business Insight
-- This analysis identifies states with stronger-than-average lending portfolios, helping management prioritize regions for strategic investment and business growth.


