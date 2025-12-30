create database project2;
use project2;

select * from debit_credit;

-- 1)
SELECT 
    SUM(Amount) AS Total_Credit_Amount
FROM debit_credit
WHERE `Transaction Type` = 'Credit';

--  2)
SELECT 
    SUM(Amount) AS Total_Debit_Amount
FROM debit_credit
WHERE `Transaction Type` = 'Debit';


-- 3)
SELECT 
    SUM(CASE WHEN `Transaction Type` = 'Credit' THEN `Amount` ELSE 0 END)
    /
    SUM(CASE WHEN `Transaction Type` = 'Debit' THEN `Amount` ELSE 0 END)
    AS Credit_to_Debit_Ratio
FROM debit_credit;


-- 4)
SELECT 
    SUM(CASE WHEN `Transaction Type` = 'Credit' THEN `Amount` ELSE 0 END)
  - SUM(CASE WHEN `Transaction Type` = 'Debit' THEN `Amount` ELSE 0 END)
    AS Net_Transaction_Amount
FROM debit_credit;

-- 5)
SELECT 
    `Account Number`,
    CASE 
        WHEN MAX(`Balance`) = 0 THEN 0
        ELSE COUNT(*) / MAX(`Balance`)
    END AS Account_Activity_Ratio
FROM debit_credit
GROUP BY `Account Number`;

-- 6)
SELECT 
    `Transaction Date` AS Transaction_Day,

    COUNT(*) AS Transactions_Per_Day,

    -- Weekly transactions (same value for all days in that week)
    COUNT(*) OVER (
        PARTITION BY YEAR(`Transaction Date`), WEEK(`Transaction Date`)
    ) AS Transactions_Per_Week,

    -- Monthly transactions (same value for all days in that month)
    COUNT(*) OVER (
        PARTITION BY YEAR(`Transaction Date`), MONTH(`Transaction Date`)
    ) AS Transactions_Per_Month

FROM debit_credit
GROUP BY `Transaction Date`
ORDER BY `Transaction Date`;

-- 7)
SELECT 
    `Branch`,
    SUM(`Amount`) AS Total_Transaction_Amount
FROM debit_credit
GROUP BY `Branch`
ORDER BY Total_Transaction_Amount DESC;


-- 8)
SELECT 
    `Bank Name`,
    SUM(`Amount`) AS Total_Transaction_Amount
FROM debit_credit
GROUP BY `Bank Name`
ORDER BY Total_Transaction_Amount DESC;


-- 9)
SELECT 
    `Transaction Method`,
    COUNT(*) AS Transaction_Count
FROM debit_credit
GROUP BY `Transaction Method`
ORDER BY Transaction_Count DESC;

-- 10)
SELECT
    curr.Branch,
    CASE 
        WHEN prev.Total_Amount = 0 THEN 0
        ELSE ((curr.Total_Amount - prev.Total_Amount) / prev.Total_Amount) * 100
    END AS Branch_Transaction_Growth_Percent
FROM
    (
        SELECT 
            Branch,
            SUM(Amount) AS Total_Amount
        FROM debit_credit
        WHERE `Transaction Date`
              BETWEEN '2024-02-01' AND '2024-02-29'
        GROUP BY Branch
    ) curr
LEFT JOIN
    (
        SELECT 
            Branch,
            SUM(Amount) AS Total_Amount
        FROM debit_credit
        WHERE `Transaction Date`
              BETWEEN '2024-01-01' AND '2024-01-31'
        GROUP BY Branch
    ) prev
ON curr.Branch = prev.Branch;

-- 11)
SELECT 
    *,
    CASE 
        WHEN Amount >= 5000 THEN 'High Risk'
        ELSE 'Normal'
    END AS High_Risk_Flag
FROM debit_credit;

-- 12)
SELECT 
    COUNT(*) AS Suspicious_Transaction_Count
FROM debit_credit
WHERE Amount >= 100000
  AND `Transaction Date`
      BETWEEN '2024-01-01' AND '2024-03-31';












