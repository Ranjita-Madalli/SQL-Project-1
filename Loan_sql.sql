use bankingproject;
select * from loandata;

-- Q.1 TOTAL LOAN AMOUNT
SELECT CONCAT('$', FORMAT(SUM(Loan_Amount) / 1000000, 2), 'M') AS Total_Loan_Amount FROM loandata;

-- Q. 6 STATE WISE LOAN AMOUNT
SELECT State_Name,CONCAT('$', FORMAT(SUM(Loan_Amount) / 1000000, 2), 'M') AS Total_Loan_Amount FROM loanData
GROUP BY State_Name
ORDER BY Total_Loan_Amount DESC;

-- Q.7 RELIGION WISE LOAN AMOUNT
SELECT Religion,CONCAT('$', FORMAT(SUM(Loan_Amount) / 1000000, 2), 'M') AS Total_Loan_Amount FROM loanData
GROUP BY Religion
ORDER BY Total_Loan_Amount DESC;

-- Q 2. Total Loans (No. of loans)//
SELECT COUNT(Loan_Amount) AS Total_Loans FROM loandata;

use loan_analyst;

--# Q.13 Delinquent loan rate
select	
concat(round(sum(case when Is_Delinquent_Loan="y" then 1 else 0 end)*100/count(*),2),"%") as delinquent_laon_rate
from loandata;

----# Q.14 default loan rate
select 
concat(round(sum(case when Is_Default_Loan="y" then 1 else 0 end	)*100/count(*),2),"%") as Default_loan_rate
from loandata;


# Q.5 total revenue

SELECT 
    branch_name,
    concat(round(
        (SUM(Int_Rate + Total_Fees) * 100.0) / 
        (SELECT SUM(Int_Rate + Total_Fees) FROM loandata),
        2
    ),"%") AS revenue_percent
FROM 
    loandata
GROUP BY 
    branch_name
ORDER BY 
    revenue_percent DESC
LIMIT 10;


-- Q.4 Total interest//
SELECT concat('$',FORMAT(SUM(Total_Rrec_int)/1000000,2),'M') AS Total_Interest from loandata;

-- Q. 9 Disbursement Trend (Month Wise)
SELECT
    DATE_FORMAT(Disbursement_Date, '%Y-%m') AS disbursement_month,
    concat('$',FORMAT(SUM(Loan_Amount)/1000000,2),'M') AS total_loan_amount
FROM
    loandata
GROUP BY
    disbursement_month
ORDER BY
    disbursement_month;
    
-- Q. 9 Disbursement Trend (Year Wise)
SELECT
    YEAR(Disbursement_Date) AS disbursement_year,
    concat('$',FORMAT(SUM(Loan_Amount)/1000000,2),'M') AS total_loan_amount
FROM
    loandata
GROUP BY
    disbursement_year
ORDER BY
    disbursement_year;
    
-- Q. 9 Disbursement Trend (Quarter Wise)
SELECT
    YEAR(Disbursement_Date) AS disbursement_year,
    QUARTER(Disbursement_Date) AS disbursement_quarter,
     DATE_FORMAT(Disbursement_Date, '%Y-%m') AS disbursement_month,
    concat('$',FORMAT(SUM(Loan_Amount)/1000000,2),'M') AS total_loan_amount
FROM
    loandata
GROUP BY
 disbursement_month,
    disbursement_year,
    disbursement_quarter
ORDER BY
  disbursement_month,
    disbursement_year,
    disbursement_quarter;
    
-- Q. 15 Status wise loan//
SELECT 
    Loan_Status,
    concat('$',format(SUM(CASE WHEN Is_Delinquent_Loan = 'Y' THEN Loan_Amount ELSE 0 END)/1000000,2),'M') AS Delinquent_Amount_Y,  
    concat('$',format(SUM(CASE WHEN Is_Delinquent_Loan = 'N' THEN Loan_Amount ELSE 0 END)/1000000,2),'M')AS Delinquent_Amount_N  
FROM
    loandata
GROUP BY Loan_Status
ORDER BY Loan_Status;

-- Q.11 Default loan count//
SELECT COUNT(*) AS Default_Loan_Count
FROM LoanData
WHERE Is_Default_Loan = 'Y';

-- Q.12. Delinquent client count
SELECT COUNT(*) AS Delinquent_Loan_Count
FROM loandata
WHERE Is_Delinquent_Loan = 'Y';

--
-- Example: fix string dates (if any)

-- Q.16 Age Group-Wise Loan: Categorizes loans by borrowers’ age groups
SELECT CASE
WHEN Age < 18 THEN 'Under 18'
WHEN Age BETWEEN 18 AND 24 THEN '18-24'
WHEN Age BETWEEN 25 AND 34 THEN '25-34'
WHEN Age BETWEEN 35 AND 44 THEN '35-44'
WHEN Age BETWEEN 45 AND 54 THEN '45-54'
ELSE '55+'
END AS Age_Group,
COUNT(*) AS Total_Loans,
SUM(Loan_Amount) AS Total_Amount,
AVG(Loan_Amount) AS Average_Amount
FROM loandata
GROUP BY Age_Group
ORDER BY Age_Group;

-- Q.17 Loan Maturity: Tracks the timeline until full repayment 
SELECT
Account_ID,
Client_Name,
Disbursement_Date,
Term,
Closed_Date,
DATE_ADD(Disbursement_Date, INTERVAL Term MONTH) AS Projected_Maturity_Date,
CASE
WHEN Closed_Date IS NOT NULL THEN Closed_Date
ELSE DATE_ADD(Disbursement_Date, INTERVAL Term MONTH)
END AS Actual_Maturity_Date,
CASE
WHEN Closed_Date IS NULL THEN TIMESTAMPDIFF(MONTH, CURDATE(), DATE_ADD(Disbursement_Date, INTERVAL Term MONTH))
ELSE 0
END AS Months_To_Maturity
FROM loandata;

-- Q.18 No Verified Loans: Identifies loans without proper verification.
SELECT
`Branch_Name`,
COUNT(*) AS Total_Loans,
SUM(CASE WHEN `Verification_Status` IS NULL 
OR `Verification_Status` IN ('No', 'Not Verified', 'Unverified', '') 
THEN 1 ELSE 0 END) AS No_Verified_Loans,
ROUND(100 * SUM(CASE WHEN `Verification_Status` IS NULL 
OR `Verification_Status` IN ('No', 'Not Verified', 'Unverified', '') 
THEN 1 ELSE 0 END) / COUNT(*), 2) AS Pct_Unverified
FROM loandata
GROUP BY `Branch_Name`
ORDER BY Pct_Unverified DESC;


# Q.3 Total Collection: Reflects repayment performance, including principal and interest.
select concat("$ ",round(sum(Total_Rec_Prncp + Total_Rrec_int)/1000000,2), " M") as "Total collection " from  loandata;


# Q.8 Product Group-Wise Loan: Categorizes loans by product types (e.g., personal, auto).

select Purpose_Category as Product_group,
concat(" $ ",round(sum(Loan_Amount)/1000000,2)," M") as total_loan_amount from loandata
group by Purpose_Category
order by total_loan_amount desc ;

# Q.10 Grade-Wise Loan: Assesses portfolio risk by borrower credit grades.
select Grrade as Grade ,
concat(" $ ",round(sum(Loan_Amount)/1000000,2)," M") as total_loan_amount from loandata
group by Grade
order by total_loan_amount desc ;


