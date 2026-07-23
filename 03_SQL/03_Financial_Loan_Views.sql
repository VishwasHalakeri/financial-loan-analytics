-- =====================================================
-- Financial Loan Analytics Project
-- =====================================================


-- =====================================================
-- Financial Loan Views
-- =====================================================


USE financial_loan_warehouse;


-- =====================================================
-- vw_executive_dashboard
-- =====================================================

CREATE OR REPLACE VIEW vw_executive_dashboard AS

SELECT
    f.loan_key,
    f.date_key,
    f.borrower_key,
    f.loan_detail_key,
    f.purpose_key,
    f.state_key,
    f.financial_profile_key,
    f.credit_history_key,
    d.issue_year,
    d.quarter,
    d.month_number,
    d.month_name,
    d.issue_month,
    l.term,
    l.grade,
    l.sub_grade,
    l.loan_status,
    l.interest_rate,
    l.initial_listing_status,
    l.disbursement_method,
    b.homeownership,
    b.verified_income,
    b.application_type,
    s.state,
    p.loan_purpose,
    fin.annual_income,
    fin.annual_income_joint,
    fin.debt_to_income,
    fin.debt_to_income_joint,
    fin.verification_income_joint,
    f.loan_amount,
    f.installment,
    f.balance,
    f.paid_total,
    f.paid_principal,
    f.paid_interest,
    f.paid_late_fees

FROM fact_loan f
INNER JOIN dim_date d
ON f.date_key = d.date_key
INNER JOIN dim_loan l
ON f.loan_detail_key = l.loan_detail_key
INNER JOIN dim_borrower b
ON f.borrower_key = b.borrower_key
INNER JOIN dim_state s
ON f.state_key = s.state_key
INNER JOIN dim_purpose p
ON f.purpose_key = p.purpose_key
INNER JOIN dim_financial_profile fin
ON f.financial_profile_key = fin.financial_profile_key;
    
SELECT * FROM vw_executive_dashboard;



-- =====================================================
-- vw_portfolio_dashboard
-- =====================================================

CREATE OR REPLACE VIEW vw_portfolio_dashboard AS

SELECT
    f.date_key,
    f.state_key,
    f.purpose_key,
    f.loan_detail_key,
    f.financial_profile_key,
    d.issue_year,
    d.quarter,
    d.month_number,
    d.month_name,
    d.issue_month,
    s.state,
    p.loan_purpose,
    l.term,
    l.grade,
    l.sub_grade,
    l.loan_status,
    COUNT(f.loan_key)                           AS total_loans,
    SUM(f.loan_amount)                          AS total_funded_amount,
    SUM(f.paid_total)                           AS total_received_amount,
    SUM(f.balance)                              AS outstanding_balance,
    AVG(l.interest_rate)                        AS avg_interest_rate,
    AVG(fin.debt_to_income)                     AS avg_dti,
    AVG(f.installment)                          AS avg_installment,
    SUM(f.paid_principal)                       AS total_principal_received,
    SUM(f.paid_interest)                        AS total_interest_received,
    SUM(f.paid_late_fees)                       AS total_late_fee_received

FROM fact_loan f
INNER JOIN dim_date d
    ON f.date_key = d.date_key
INNER JOIN dim_state s
    ON f.state_key = s.state_key
INNER JOIN dim_purpose p
    ON f.purpose_key = p.purpose_key
INNER JOIN dim_loan l
    ON f.loan_detail_key = l.loan_detail_key
INNER JOIN dim_financial_profile fin
    ON f.financial_profile_key = fin.financial_profile_key
GROUP BY
    f.date_key,
    f.state_key,
    f.purpose_key,
    f.loan_detail_key,
    f.financial_profile_key,
    d.issue_year,
    d.quarter,
    d.month_number,
    d.month_name,
    d.issue_month,
    s.state,
    p.loan_purpose,
    l.term,
    l.grade,
    l.sub_grade,
    l.loan_status;
    
    
SELECT * FROM vw_portfolio_dashboard;



-- =====================================================
-- vw_borrower_dashboard
-- =====================================================

CREATE OR REPLACE VIEW vw_borrower_dashboard AS

SELECT
    d.date_key,
    d.issue_year,
    d.quarter,
    d.month_number,
    d.month_name,
    d.issue_month,
    b.homeownership,
    b.verified_income,
    b.application_type,
    s.state,
    ROUND(AVG(fin.annual_income),2)              AS avg_annual_income,
    ROUND(AVG(fin.annual_income_joint),2)        AS avg_joint_income,
    ROUND(AVG(fin.debt_to_income),2)             AS avg_dti,
    ROUND(AVG(fin.debt_to_income_joint),2)       AS avg_joint_dti,

    SUM(
        CASE
            WHEN fin.verification_income_joint='Verified'
            THEN 1
            ELSE 0
        END
    )                                            AS verified_joint_income_count,

    COUNT(f.loan_key)                            AS total_loans,
    SUM(f.loan_amount)                           AS total_funded_amount,
    ROUND(SUM(f.paid_total),2)                   AS total_received_amount,
    SUM(f.balance)                               AS outstanding_balance,
    ROUND(AVG(l.interest_rate),2)                AS avg_interest_rate,
    ROUND(AVG(f.installment),2)                  AS avg_installment,
    SUM(f.paid_principal)                        AS total_principal_received,
    SUM(f.paid_interest)                         AS total_interest_received,
    ROUND(SUM(f.paid_late_fees),2)               AS total_late_fee_received

FROM fact_loan f
INNER JOIN dim_date d
ON f.date_key = d.date_key
INNER JOIN dim_borrower b
ON f.borrower_key = b.borrower_key
INNER JOIN dim_financial_profile fin
ON f.financial_profile_key = fin.financial_profile_key
INNER JOIN dim_state s
ON f.state_key = s.state_key
INNER JOIN dim_loan l
ON f.loan_detail_key = l.loan_detail_key

GROUP BY
    d.date_key,
    d.issue_year,
    d.quarter,
    d.month_number,
    d.month_name,
    d.issue_month,
    b.homeownership,
    b.verified_income,
    b.application_type,
    s.state;
    
SELECT * FROM vw_borrower_dashboard;



-- =====================================================
-- vw_risk_dashboard
-- =====================================================

CREATE OR REPLACE VIEW vw_risk_dashboard AS

SELECT
    f.date_key,
    f.loan_detail_key,
    f.borrower_key,
    f.purpose_key,
    f.state_key,
    f.financial_profile_key,
    d.issue_year,
    d.quarter,
    d.month_number,
    d.month_name,
    d.issue_month,
    l.loan_status,
    l.grade,
    l.sub_grade,
    l.term,
    s.state,
    p.loan_purpose,
    b.homeownership,
    b.verified_income,
    b.application_type,
    COUNT(f.loan_key)                        AS total_loans,
    SUM(f.loan_amount)                       AS total_funded_amount,
    SUM(f.balance)                           AS outstanding_balance,
    SUM(f.paid_total)                        AS total_received_amount,
    AVG(l.interest_rate)                     AS avg_interest_rate,
    AVG(fin.debt_to_income)                  AS avg_dti,
    AVG(f.installment)                       AS avg_installment,
    SUM(f.paid_principal)                    AS total_principal_received,
    SUM(f.paid_interest)                     AS total_interest_received,
    SUM(f.paid_late_fees)                    AS total_late_fee_received,

    SUM(
        CASE
            WHEN l.loan_status IN
            (
                'Charged Off',
                'Late (31-120 days)',
                'Late (16-30 days)',
                'Default'
            )
            THEN 1
            ELSE 0
        END
    )                                        AS risky_loans,

    SUM(
        CASE
            WHEN l.loan_status IN
            (
                'Charged Off',
                'Late (31-120 days)',
                'Late (16-30 days)',
                'Default'
            )
            THEN f.loan_amount
            ELSE 0
        END
    )                                        AS risky_portfolio

FROM fact_loan f
INNER JOIN dim_date d
ON f.date_key = d.date_key
INNER JOIN dim_loan l
ON f.loan_detail_key = l.loan_detail_key
INNER JOIN dim_state s
ON f.state_key = s.state_key
INNER JOIN dim_purpose p
ON f.purpose_key = p.purpose_key
INNER JOIN dim_borrower b
ON f.borrower_key = b.borrower_key
INNER JOIN dim_financial_profile fin
ON f.financial_profile_key = fin.financial_profile_key

GROUP BY
    f.date_key,
    f.loan_detail_key,
    f.borrower_key,
    f.purpose_key,
    f.state_key,
    f.financial_profile_key,
    d.issue_year,
    d.quarter,
    d.month_number,
    d.month_name,
    d.issue_month,
    l.loan_status,
    l.grade,
    l.sub_grade,
    l.term,
    s.state,
    p.loan_purpose,
    b.homeownership,
    b.verified_income,
    b.application_type;
    
    
SELECT * FROM vw_risk_dashboard;



-- =====================================================
-- vw_financial_dashboard
-- =====================================================

CREATE OR REPLACE VIEW vw_financial_dashboard AS

SELECT
    d.date_key,
    d.issue_year,
    d.quarter,
    d.month_number,
    d.month_name,
    d.issue_month,
    l.term,
    l.grade,
    l.sub_grade,
    l.loan_status,
    l.disbursement_method,
    l.initial_listing_status,
    b.application_type,
    b.homeownership,
    b.verified_income,
    s.state,
    p.loan_purpose,
	COUNT(f.loan_key)                    AS total_loans,
    SUM(f.loan_amount)                   AS total_funded_amount,
    ROUND(SUM(f.paid_total),2)           AS total_received_amount,
    SUM(f.balance)                       AS outstanding_balance,
    SUM(f.paid_principal)                AS total_principal_received,
    SUM(f.paid_interest)                 AS total_interest_received,
    ROUND(SUM(f.paid_late_fees),2)       AS total_late_fee_received,
    ROUND(AVG(f.installment),2)          AS avg_installment,
    ROUND(AVG(l.interest_rate),2)        AS avg_interest_rate,

    ROUND(
        SUM(f.paid_interest + f.paid_late_fees),
        2
    )                                   AS total_revenue,

    ROUND(
        (
            SUM(f.paid_interest + f.paid_late_fees)
            /
            NULLIF(SUM(f.loan_amount),0)
        ) * 100,
        2
    )                                   AS revenue_yield_pct,

    ROUND(
        (
            SUM(f.paid_total)
            /
            NULLIF(SUM(f.loan_amount),0)
        ) * 100,
        2
    )                                   AS collection_rate_pct,

    ROUND(
        (
            SUM(f.balance)
            /
            NULLIF(SUM(f.loan_amount),0)
        ) * 100,
        2
    )                                   AS outstanding_balance_pct

FROM fact_loan f
INNER JOIN dim_date d
ON f.date_key = d.date_key
INNER JOIN dim_loan l
ON f.loan_detail_key = l.loan_detail_key
INNER JOIN dim_borrower b
ON f.borrower_key = b.borrower_key
INNER JOIN dim_state s
ON f.state_key = s.state_key
INNER JOIN dim_purpose p
ON f.purpose_key = p.purpose_key

GROUP BY
    d.date_key,
    d.issue_year,
    d.quarter,
    d.month_number,
    d.month_name,
    d.issue_month,
    l.term,
    l.grade,
    l.sub_grade,
    l.loan_status,
    l.disbursement_method,
    l.initial_listing_status,
    b.application_type,
    b.homeownership,
    b.verified_income,
    s.state,
    p.loan_purpose;
    

SELECT * FROM vw_financial_dashboard;


-- =====================================================
-- vw_credit_history_dashboard
-- =====================================================

CREATE OR REPLACE VIEW vw_credit_history_dashboard AS

SELECT
    d.date_key,
    d.issue_year,
    d.quarter,
    d.month_number,
    d.month_name,
    d.issue_month,
    l.grade,
    l.sub_grade,
    l.loan_status,
    l.term,
    s.state,
    ROUND(AVG(ch.delinq_2y),2)                               AS avg_delinq_2y,
    ROUND(AVG(ch.inquiries_last_12m),2)                      AS avg_inquiries_last_12m,
    ROUND(AVG(ch.total_credit_lines),2)                      AS avg_total_credit_lines,
    ROUND(AVG(ch.open_credit_lines),2)                       AS avg_open_credit_lines,
    ROUND(AVG(ch.total_credit_limit),2)                      AS avg_total_credit_limit,
    ROUND(AVG(ch.total_credit_utilized),2)                   AS avg_credit_utilized,
    ROUND(AVG(ch.num_historical_failed_to_pay),2)            AS avg_failed_to_pay,
    ROUND(AVG(ch.current_accounts_delinq),2)                 AS avg_current_accounts_delinq,
    ROUND(AVG(ch.current_installment_accounts),2)            AS avg_installment_accounts,
    ROUND(AVG(ch.accounts_opened_24m),2)                     AS avg_accounts_opened_24m,
    ROUND(AVG(ch.num_satisfactory_accounts),2)               AS avg_satisfactory_accounts,
    ROUND(AVG(ch.num_active_debit_accounts),2)               AS avg_active_debit_accounts,
    ROUND(AVG(ch.num_total_cc_accounts),2)                   AS avg_total_cc_accounts,
    ROUND(AVG(ch.num_open_cc_accounts),2)                    AS avg_open_cc_accounts,
    ROUND(AVG(ch.num_cc_carrying_balance),2)                 AS avg_cc_carrying_balance,
    ROUND(AVG(ch.num_mort_accounts),2)                       AS avg_mortgage_accounts,
    ROUND(AVG(ch.account_never_delinq_percent),2)            AS avg_never_delinq_percent,
    ROUND(AVG(ch.tax_liens),2)                               AS avg_tax_liens,
    ROUND(AVG(ch.public_record_bankrupt),2)                  AS avg_bankrupt_records,
    COUNT(f.loan_key)                                        AS total_loans,
    SUM(f.loan_amount)                                       AS total_funded_amount,
    ROUND(SUM(f.paid_total),2)                               AS total_received_amount,
    SUM(f.balance)                                           AS outstanding_balance,
    ROUND(AVG(l.interest_rate),2)                            AS avg_interest_rate,
    ROUND(AVG(fin.debt_to_income),2)                         AS avg_dti,
    SUM(f.paid_principal)                                    AS total_principal_received,
    SUM(f.paid_interest)                                     AS total_interest_received,
    ROUND(SUM(f.paid_late_fees),2)                           AS total_late_fee_received

FROM fact_loan f
INNER JOIN dim_date d
ON f.date_key = d.date_key
INNER JOIN dim_loan l
ON f.loan_detail_key = l.loan_detail_key
INNER JOIN dim_credit_history ch
ON f.credit_history_key = ch.credit_history_key
INNER JOIN dim_financial_profile fin
ON f.financial_profile_key = fin.financial_profile_key
INNER JOIN dim_state s
ON f.state_key = s.state_key
GROUP BY
    d.date_key,
    d.issue_year,
    d.quarter,
    d.month_number,
    d.month_name,
    d.issue_month,
    l.grade,
    l.sub_grade,
    l.loan_status,
    l.term,
    s.state;


SELECT * FROM vw_credit_history_dashboard;
