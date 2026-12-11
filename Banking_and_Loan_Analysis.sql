CREATE DATABASE IF NOT EXISTS banking_analysis;
USE banking_analysis;
SELECT COUNT(*) AS total_loans
FROM banking_analysis.loan_train;
DESCRIBE banking_analysis.loan_train;
SHOW VARIABLES LIKE 'local_infile';
CREATE TABLE banking_analysis.loan_full
LIKE banking_analysis.loan_raw;

LOAD DATA LOCAL INFILE 'E:/loan_train.csv'
INTO TABLE banking_analysis.loan_full
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT COUNT(*) AS total_loans
FROM banking_analysis.loan_full;

SELECT id, COUNT(*) AS duplicate_count
FROM banking_analysis.loan_full
GROUP BY id
HAVING COUNT(*) > 1;

SELECT
    SUM(id IS NULL OR TRIM(id) = '') AS missing_id,
    SUM(loan_amnt IS NULL OR TRIM(loan_amnt) = '') AS missing_loan_amount,
    SUM(annual_inc IS NULL OR TRIM(annual_inc) = '') AS missing_income,
    SUM(int_rate IS NULL OR TRIM(int_rate) = '') AS missing_interest_rate,
    SUM(loan_status IS NULL OR TRIM(loan_status) = '') AS missing_status
FROM banking_analysis.loan_full;

DESCRIBE banking_analysis.loan_full;

SELECT
    id,
    CAST(loan_amnt AS DECIMAL(12,2)) AS loan_amount,
    CAST(annual_inc AS DECIMAL(15,2)) AS annual_income,
    CAST(REPLACE(int_rate, '%', '') AS DECIMAL(5,2)) AS interest_rate
FROM banking_analysis.loan_full
LIMIT 10;

SELECT
    SUM(CASE WHEN TRIM(loan_amnt) NOT REGEXP
        '^[0-9]+([.][0-9]+)?$' THEN 1 ELSE 0 END)
        AS invalid_loan_amount,

    SUM(CASE WHEN TRIM(annual_inc) NOT REGEXP
        '^[0-9]+([.][0-9]+)?$' THEN 1 ELSE 0 END)
        AS invalid_income,

    SUM(CASE WHEN TRIM(int_rate) NOT REGEXP
        '^[0-9]+([.][0-9]+)?%$' THEN 1 ELSE 0 END)
        AS invalid_interest_rate

FROM banking_analysis.loan_full;

CREATE TABLE banking_analysis.loan_clean AS
SELECT
    id,
    CAST(loan_amnt AS DECIMAL(12,2)) AS loan_amount,
    CAST(annual_inc AS DECIMAL(15,2)) AS annual_income,
    CAST(REPLACE(int_rate, '%', '') AS DECIMAL(5,2)) AS interest_rate,
    TRIM(loan_status) AS loan_status,
    TRIM(grade) AS grade,
    TRIM(term) AS term,
    TRIM(purpose) AS purpose,
    TRIM(home_ownership) AS home_ownership
FROM banking_analysis.loan_full;

SELECT *
FROM banking_analysis.loan_clean
LIMIT 10;

SELECT
    COUNT(*) AS total_loans,
    SUM(loan_amount) AS total_loan_amount,
    ROUND(AVG(loan_amount), 2) AS average_loan_amount,
    ROUND(AVG(interest_rate), 2) AS average_interest_rate,
    ROUND(AVG(annual_income), 2) AS average_annual_income
FROM banking_analysis.loan_clean;

SELECT
    loan_status,
    COUNT(*) AS total_loans,
    ROUND(COUNT(*) * 100.0 /
        (SELECT COUNT(*)
         FROM banking_analysis.loan_clean), 2)
        AS percentage
FROM banking_analysis.loan_clean
GROUP BY loan_status;

SELECT
    grade,
    COUNT(*) AS total_loans,
    SUM(loan_amount) AS total_loan_amount,
    ROUND(AVG(interest_rate), 2) AS average_interest_rate
FROM banking_analysis.loan_clean
GROUP BY grade
ORDER BY average_interest_rate DESC;

SELECT
    purpose,
    COUNT(*) AS total_loans,
    SUM(loan_amount) AS total_loan_amount,
    ROUND(AVG(loan_amount), 2) AS average_loan_amount
FROM banking_analysis.loan_clean
GROUP BY purpose
ORDER BY total_loans DESC;

SELECT
    grade,
    COUNT(*) AS total_loans,
    SUM(CASE WHEN loan_status = '1'
        THEN 1 ELSE 0 END) AS status_1_loans,
    ROUND(
        SUM(CASE WHEN loan_status = '1'
            THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS status_1_percentage
FROM banking_analysis.loan_clean
GROUP BY grade
ORDER BY status_1_percentage DESC;

SELECT
    CASE
        WHEN annual_income < 40000 THEN 'Low Income'
        WHEN annual_income <= 80000 THEN 'Medium Income'
        ELSE 'High Income'
    END AS income_category,
    COUNT(*) AS total_loans,
    ROUND(AVG(loan_amount), 2) AS average_loan_amount,
    ROUND(AVG(interest_rate), 2) AS average_interest_rate
FROM banking_analysis.loan_clean
GROUP BY income_category
ORDER BY average_interest_rate DESC;

SELECT
    SUM(CAST(funded_amnt AS DECIMAL(15,2)))
        AS total_funded_amount,
    SUM(CAST(total_pymnt AS DECIMAL(15,2)))
        AS total_payment_received
FROM banking_analysis.loan_full;

SELECT
    SUM(CASE
        WHEN funded_amnt IS NULL
        OR TRIM(funded_amnt) NOT REGEXP '^[0-9]+([.][0-9]+)?$'
        THEN 1 ELSE 0
    END) AS invalid_funded_amount,
    SUM(CASE
        WHEN total_pymnt IS NULL
        OR TRIM(total_pymnt) NOT REGEXP '^[0-9]+([.][0-9]+)?$'
        THEN 1 ELSE 0
    END) AS invalid_payment_amount
FROM banking_analysis.loan_full;