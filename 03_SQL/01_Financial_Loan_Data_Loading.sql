-- =====================================================
-- Financial Loan Analytics Project
-- =====================================================

-- =====================================================
-- Financial Loan Data Loading
-- =====================================================


CREATE DATABASE IF NOT EXISTS financial_loan_warehouse
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;


USE financial_loan_warehouse;


SELECT DATABASE() AS active_database;

SET FOREIGN_KEY_CHECKS = 0;


-- =====================================================
-- Dimension: State
-- =====================================================

DROP TABLE IF EXISTS dim_state;


CREATE TABLE dim_state (
    state_key INT PRIMARY KEY,
    state CHAR(2) NOT NULL
);


-- =====================================================
-- Dimension: Loan Purpose
-- =====================================================

DROP TABLE IF EXISTS dim_purpose;

CREATE TABLE dim_purpose (
    purpose_key INT PRIMARY KEY,
    loan_purpose VARCHAR(50) NOT NULL
);


-- =====================================================
-- Dimension: Borrower
-- =====================================================

DROP TABLE IF EXISTS dim_borrower;

CREATE TABLE dim_borrower (
    borrower_key INT PRIMARY KEY,
    homeownership VARCHAR(20) NOT NULL,
    verified_income VARCHAR(25) NOT NULL,
    application_type VARCHAR(20) NOT NULL
);


-- =====================================================
-- Dimension: Loan
-- =====================================================

DROP TABLE IF EXISTS dim_loan;

CREATE TABLE dim_loan (
    loan_detail_key INT PRIMARY KEY,
    term SMALLINT NOT NULL,
    interest_rate DECIMAL(5,2) NOT NULL,
    grade CHAR(1) NOT NULL,
    sub_grade CHAR(2) NOT NULL,
    loan_status VARCHAR(30) NOT NULL,
    initial_listing_status VARCHAR(20) NOT NULL,
    disbursement_method VARCHAR(20) NOT NULL
);


-- =====================================================
-- Dimension: Financial Profile
-- =====================================================

DROP TABLE IF EXISTS dim_financial_profile;

CREATE TABLE dim_financial_profile (
    financial_profile_key INT PRIMARY KEY,
    annual_income DECIMAL(15,2) NOT NULL,
    annual_income_joint DECIMAL(15,2),
    debt_to_income DECIMAL(6,2),
    debt_to_income_joint DECIMAL(6,2),
    verification_income_joint VARCHAR(25)
);


-- =====================================================
-- Dimension: Credit History
-- =====================================================

DROP TABLE IF EXISTS dim_credit_history;

CREATE TABLE dim_credit_history (
    credit_history_key INT PRIMARY KEY,
    earliest_credit_line YEAR NOT NULL,
    delinq_2y TINYINT NOT NULL,
    months_since_last_delinq SMALLINT,
    inquiries_last_12m TINYINT NOT NULL,
    total_credit_lines SMALLINT NOT NULL,
    open_credit_lines SMALLINT NOT NULL,
    total_credit_limit DECIMAL(15,2) NOT NULL,
    total_credit_utilized DECIMAL(15,2) NOT NULL,
    num_collections_last_12m TINYINT NOT NULL,
    num_historical_failed_to_pay SMALLINT NOT NULL,
    months_since_90d_late SMALLINT,
    current_accounts_delinq TINYINT NOT NULL,
    total_collection_amount_ever DECIMAL(15,2) NOT NULL,
    current_installment_accounts SMALLINT NOT NULL,
    accounts_opened_24m SMALLINT NOT NULL,
    months_since_last_credit_inquiry SMALLINT,
    num_satisfactory_accounts SMALLINT NOT NULL,
    num_accounts_120d_past_due SMALLINT NOT NULL,
    num_accounts_30d_past_due SMALLINT NOT NULL,
	num_active_debit_accounts SMALLINT NOT NULL,
    total_debit_limit DECIMAL(15,2) NOT NULL,
    num_total_cc_accounts SMALLINT NOT NULL,
    num_open_cc_accounts SMALLINT NOT NULL,
    num_cc_carrying_balance SMALLINT NOT NULL,
    num_mort_accounts SMALLINT NOT NULL,
    account_never_delinq_percent DECIMAL(5,2) NOT NULL,
    tax_liens TINYINT NOT NULL,
    public_record_bankrupt TINYINT NOT NULL
);

ALTER TABLE dim_credit_history
MODIFY COLUMN num_accounts_120d_past_due SMALLINT NULL;


-- =====================================================
-- Dimension: Date
-- =====================================================

DROP TABLE IF EXISTS dim_date;

CREATE TABLE dim_date (
    date_key INT PRIMARY KEY,
    issue_month DATE NOT NULL,
    issue_year YEAR NOT NULL,
    month_number TINYINT NOT NULL,
    month_name VARCHAR(15) NOT NULL,
    quarter TINYINT NOT NULL
);


-- =====================================================
-- Fact Table : fact_loan
-- =====================================================

DROP TABLE IF EXISTS fact_loan;

CREATE TABLE fact_loan (
    loan_key INT PRIMARY KEY,
    borrower_key INT NOT NULL,
    loan_detail_key INT NOT NULL,
    purpose_key INT NOT NULL,
    state_key INT NOT NULL,
    financial_profile_key INT NOT NULL,
    credit_history_key INT NOT NULL,
    date_key INT NOT NULL,
    loan_amount DECIMAL(12,2) NOT NULL,
    installment DECIMAL(10,2) NOT NULL,
    balance DECIMAL(12,2) NOT NULL,
    paid_total DECIMAL(15,10) NOT NULL,
    paid_principal DECIMAL(12,2) NOT NULL,
    paid_interest DECIMAL(12,2) NOT NULL,
    paid_late_fees DECIMAL(15,10) NOT NULL,
    
    CONSTRAINT fk_fact_borrower
        FOREIGN KEY (borrower_key)
        REFERENCES dim_borrower(borrower_key),

    CONSTRAINT fk_fact_loan
        FOREIGN KEY (loan_detail_key)
        REFERENCES dim_loan(loan_detail_key),

    CONSTRAINT fk_fact_purpose
        FOREIGN KEY (purpose_key)
        REFERENCES dim_purpose(purpose_key),

    CONSTRAINT fk_fact_state
        FOREIGN KEY (state_key)
        REFERENCES dim_state(state_key),

    CONSTRAINT fk_fact_financial
        FOREIGN KEY (financial_profile_key)
        REFERENCES dim_financial_profile(financial_profile_key),

    CONSTRAINT fk_fact_credit
        FOREIGN KEY (credit_history_key)
        REFERENCES dim_credit_history(credit_history_key),

    CONSTRAINT fk_fact_date
        FOREIGN KEY (date_key)
        REFERENCES dim_date(date_key)

);

SET FOREIGN_KEY_CHECKS = 1;


SELECT
    TABLE_NAME,
    COLUMN_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'financial_loan_warehouse'
  AND TABLE_NAME = 'fact_loan'
  AND REFERENCED_TABLE_NAME IS NOT NULL;


SHOW TABLES;

DESCRIBE dim_borrower;
DESCRIBE dim_credit_history;
DESCRIBE dim_date;
DESCRIBE dim_financial_profile;
DESCRIBE dim_state;
DESCRIBE dim_loan;
DESCRIBE dim_purpose;
DESCRIBE fact_loan;


SHOW CREATE TABLE dim_state;
SHOW CREATE TABLE dim_purpose;
SHOW CREATE TABLE dim_borrower;
SHOW CREATE TABLE dim_loan;
SHOW CREATE TABLE dim_financial_profile;
SHOW CREATE TABLE dim_credit_history;
SHOW CREATE TABLE dim_date;


SHOW VARIABLES LIKE 'secure_file_priv';


-- =====================================================
-- Dimension: State
-- =====================================================

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/dim_state.csv'
INTO TABLE dim_state
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;


-- =====================================================
-- Dimension: Purpose
-- =====================================================

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/dim_purpose.csv'
INTO TABLE dim_purpose
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;


-- =====================================================
-- Dimension: Borrower
-- =====================================================

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/dim_borrower.csv'
INTO TABLE dim_borrower
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;


-- =====================================================
-- Dimension: Loan
-- =====================================================

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/dim_loan.csv'
INTO TABLE dim_loan
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;


-- =====================================================
-- Dimension: Financial Profile
-- =====================================================

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/dim_financial_profile.csv'
INTO TABLE dim_financial_profile
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    financial_profile_key,
    annual_income,
    @annual_income_joint,
    @debt_to_income,
    @debt_to_income_joint,
    @verification_income_joint
)
SET
    annual_income_joint = NULLIF(@annual_income_joint, ''),
    debt_to_income = NULLIF(@debt_to_income, ''),
    debt_to_income_joint = NULLIF(@debt_to_income_joint, ''),
    verification_income_joint = NULLIF(@verification_income_joint, '');


-- =====================================================
-- Dimension: Credit History
-- =====================================================

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/dim_credit_history.csv'
INTO TABLE dim_credit_history
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    credit_history_key,
    earliest_credit_line,
    delinq_2y,
    @months_since_last_delinq,
    inquiries_last_12m,
    total_credit_lines,
    open_credit_lines,
    total_credit_limit,
    total_credit_utilized,
    num_collections_last_12m,
    num_historical_failed_to_pay,
    @months_since_90d_late,
    current_accounts_delinq,
    total_collection_amount_ever,
    current_installment_accounts,
    accounts_opened_24m,
    @months_since_last_credit_inquiry,
    num_satisfactory_accounts,
    @num_accounts_120d_past_due,
    num_accounts_30d_past_due,
    num_active_debit_accounts,
    total_debit_limit,
    num_total_cc_accounts,
    num_open_cc_accounts,
    num_cc_carrying_balance,
    num_mort_accounts,
    account_never_delinq_percent,
    tax_liens,
    public_record_bankrupt
)
SET
months_since_last_delinq =
    NULLIF(@months_since_last_delinq,''),

months_since_90d_late =
    NULLIF(@months_since_90d_late,''),

months_since_last_credit_inquiry =
    NULLIF(@months_since_last_credit_inquiry,''),
    
num_accounts_120d_past_due =
    NULLIF(@num_accounts_120d_past_due,'');


-- =====================================================
-- Dimension: Date
-- =====================================================

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/dim_date.csv'
INTO TABLE dim_date
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;


-- =====================================================
-- Fact Table : fact_loan
-- =====================================================

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/fact_loan.csv'
INTO TABLE fact_loan
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;