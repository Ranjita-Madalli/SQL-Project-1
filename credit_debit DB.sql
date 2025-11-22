use debitcredit;
select * from debitandcredit;

-- Q.1 TOTAL CREDIT AMOUNT
SELECT CONCAT('$', FORMAT(SUM(Amount) / 1000000, 2), 'M') AS Total_Credit_Amount FROM DebitANDCredit WHERE Transaction_Type = 'Credit';

-- Q.2 TOATL DEBIT AMOUNT
SELECT CONCAT('$', FORMAT(SUM(Amount) / 1000000, 2), 'M') AS Total_Credit_Amount FROM DebitANDCredit WHERE Transaction_Type = 'Debit';

-- Q.3 Credit to debit ratio//
SELECT
    SUM(CASE WHEN Transaction_Type = 'Credit' THEN Amount ELSE 0 END) /
    SUM(CASE WHEN Transaction_Type = 'Debit' THEN Amount ELSE 0 END) AS CreditToDebitRatio
FROM
   debitandcredit;
   
   -- Q.4 Net transaction amount
   SELECT
   concat('$',format(((SUM(CASE WHEN Transaction_Type = 'Credit' THEN Amount ELSE 0 END)-
   SUM(CASE WHEN Transaction_Type = 'Debit' THEN Amount ELSE 0 END))/1000000),2),'M')
   AS net_transaction_ratio
   FROM
   debitandcredit;
   
   -- Q.5 Account Activity Ratio//
SELECT
   count(Customer_ID)/
   SUM(Balance)
   AS Account_activity_ratio
   FROM
   debitandcredit;
   
   -- Q.6 Transaction per day/week/month (A.Day wise)
   SELECT
    DATE(Transaction_Date) AS transaction_day,
    COUNT(*) AS total_transactions
FROM
    debitandcredit
GROUP BY
    transaction_day
ORDER BY
    transaction_day;
     -- Q.6 Transaction per day/week/month (B.week wise)
     SELECT
    YEAR(Transaction_Date) AS transaction_year,
    WEEK(Transaction_Date, 3) AS transaction_week_number, 
    COUNT(*) AS total_transactions
FROM
    debitandcredit
GROUP BY
    transaction_year,
    transaction_week_number
ORDER BY
    transaction_year,
    transaction_week_number;
    -- Q.6 Transaction per day/week/month (C.Month wise)
    SELECT
    DATE_FORMAT(Transaction_Date, '%Y-%m') AS transaction_month,
    COUNT(*) AS total_transactions
FROM
    debitandcredit
GROUP BY
    transaction_month
ORDER BY
    transaction_month;
    
    -- Q.7 Total Transaction Amount by Branch//
    select
    Branch , concat('$',FORMAT(SUM(Amount)/1000000,2),'M') as Total_Amount 
    from
    debitandcredit 
    group by
    Branch;