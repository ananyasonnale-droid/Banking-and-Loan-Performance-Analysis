# Banking and Loan Performance Analysis Using SQL

## Project Overview

This project analyzes banking and loan data using MySQL to understand loan performance, borrower characteristics, interest rates, credit grades and financial metrics.

## Tools Used

- MySQL
- MySQL Workbench
- Kaggle
- GitHub

## Dataset Overview

- Dataset: Lending Club Loan Dataset
- Total records: 27,003
- Original columns: 47
- Cleaned dataset columns: 9

## Project Objectives

- Analyze overall loan performance.
- Calculate key financial metrics.
- Understand loan status distribution.
- Analyze loans based on credit grades.
- Identify the most common loan purposes.
- Compare borrower income and interest rates.
- Analyze funded amounts and payments received.

## Data Cleaning and Preparation

- Created a banking database.
- Imported CSV data into MySQL.
- Checked duplicate loan IDs.
- Checked missing values in key columns.
- Validated numerical formats using REGEXP.
- Converted text values into numerical data types.
- Removed unnecessary spaces using TRIM.
- Created a separate cleaned table for analysis.

## Key Performance Indicators

| Metric | Result |
|---|---:|
| Total Loan Records | 27,003 |
| Total Loan Amount | $299,407,825 |
| Total Funded Amount | $292,070,300 |
| Total Payments Received | $320,623,376.16 |
| Average Loan Amount | $11,087.95 |
| Average Interest Rate | 11.92% |
| Average Annual Income | $68,777.71 |

## Key Business Insights

- Debt consolidation was the most common loan purpose, with 12,589 loans.
- Grade B had the highest number of loans, with 8,189 records.
- Grade G had the highest average interest rate of 21.26%.
- Grade A had the lowest average interest rate of 7.32%.
- High-income borrowers had the highest average loan amount of $15,310.21.
- Loan status 0 represented 85.27% of records, while status 1 represented 14.73%.

## SQL Concepts Used

- CREATE DATABASE
- CREATE TABLE
- LOAD DATA LOCAL INFILE
- SELECT
- COUNT, SUM and AVG
- GROUP BY
- ORDER BY
- HAVING
- CASE WHEN
- CAST
- TRIM
- REPLACE
- REGEXP
- Subqueries
- ROUND

## Project Files

- Banking_and_Loan_Analysis.sql
- README.md

## Conclusion

This project demonstrates practical SQL skills in data importing, data cleaning, validation, financial analysis and business insight generation.

## Limitations

The loan status encoding requires confirmation from the dataset documentation before interpreting it as default or successful repayment. Monetary values are assumed to be in USD. Payments received should not be interpreted as net profit.

## Author

Ananya Sonnale

Aspiring Data Analyst | SQL | Power BI | Data Analytics



## SQL Analysis Results

### 1. Data Validation
![Data Validation](Data_Validation.png.png)

### 2. Overall Loan KPIs
![Overall Loan KPIs](Overall_Loan_KPIs.png.png)

### 3. Loan Status Analysis
![Loan Status Analysis](Loan_Status_Analysis.png.png)

### 4. Loan Grade Analysis
![Loan Grade Analysis](Loan_Grade_Analysis.png.png)

### 5. Loan Purpose Analysis
![Loan Purpose Analysis](Loan_Purpose_Analysis.png.png)

### 6. Borrower Income Analysis
![Income Analysis](Income_Analysis.png.png)

### 7. Financial Performance Analysis
![Financial Analysis](Financial_Analysis.png.png)

