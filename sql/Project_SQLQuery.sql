/*
Task 3 – SQL Server Database Creation and Analysis

3.1 – Prepare the cleaned CSV file
3.2 – Create the database in SSMS
3.3 – Create the SQL Server table

*/

USE BankMarketingDB;
GO

CREATE TABLE BankMarketing (
    age INT,
    job NVARCHAR(50),
    marital NVARCHAR(20),
    education NVARCHAR(30),
    [default] NVARCHAR(10),
    balance INT,
    housing NVARCHAR(10),
    loan NVARCHAR(10),
    contact NVARCHAR(20),
    [day] INT,
    [month] NVARCHAR(10),
    duration INT,
    campaign INT,
    pdays INT,
    previous INT,
    poutcome NVARCHAR(20),
    y NVARCHAR(10),
    previously_contacted NVARCHAR(5),
    days_since_previous_contact INT NULL,
    age_group NVARCHAR(20),
    balance_group NVARCHAR(30),
    campaign_group NVARCHAR(30),
    subscribed INT
);
GO

--Verify table creation--

SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_NAME = 'BankMarketing';



--3.4 – Import the cleaned CSV into SQL Server--

USE BankMarketingDB;
GO

SELECT COUNT(*) AS TotalRecords
FROM dbo.BankMarketing;

SELECT TOP 10 *
FROM dbo.BankMarketing;

SELECT COUNT(*) AS TotalRecords
FROM dbo.BankMarketing;

USE BankMarketingDB;
GO

SELECT
    TABLE_SCHEMA,
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';



USE BankMarketingDB;
GO

SELECT 'BankMarketing' AS TableName,
       COUNT(*) AS TotalRecords
FROM dbo.BankMarketing

UNION ALL

SELECT 'bank_marketing_cleaned' AS TableName,
       COUNT(*) AS TotalRecords
FROM dbo.bank_marketing_cleaned;




--  3.5 – Transfer data into BankMarketing --
USE BankMarketingDB;
GO

INSERT INTO dbo.BankMarketing (
    age, job, marital, education, [default],
    balance, housing, loan, contact, [day],
    [month], duration, campaign, pdays, previous,
    poutcome, y, previously_contacted,
    days_since_previous_contact, age_group,
    balance_group, campaign_group, subscribed
)
SELECT
    age, job, marital, education, [default],
    balance, housing, loan, contact, [day],
    [month], duration, campaign, pdays, previous,
    poutcome, y, previously_contacted,
    TRY_CONVERT(INT, TRY_CONVERT(FLOAT, days_since_previous_contact)),
    age_group, balance_group, campaign_group, subscribed
FROM dbo.bank_marketing_cleaned;
GO



--3.6 – SQL data validation


-- Query 1 – Total records

SELECT COUNT(*) AS TotalRecords
FROM dbo.BankMarketing;

-- Query 2 – Check subscription distribution
SELECT
    y,
    COUNT(*) AS CustomerCount
FROM dbo.BankMarketing
GROUP BY y;


-- Query 3 – Check missing values

SELECT
    COUNT(*) AS TotalRecords,
    SUM(CASE WHEN job IS NULL THEN 1 ELSE 0 END) AS MissingJob,
    SUM(CASE WHEN education IS NULL THEN 1 ELSE 0 END) AS MissingEducation,
    SUM(CASE WHEN balance IS NULL THEN 1 ELSE 0 END) AS MissingBalance
FROM dbo.BankMarketing;




-- 3.7 – SQL Business Analysis


-- 3.7.1 – Overall campaign performance

USE BankMarketingDB;
GO

SELECT
    COUNT(*) AS Total_Customers,

    SUM(subscribed) AS Successful_Subscriptions,

    COUNT(*) - SUM(subscribed) AS Unsuccessful_Subscriptions,

    ROUND(
        SUM(subscribed) * 100.0 / COUNT(*), 2
    ) AS Conversion_Rate,

    ROUND(AVG(CAST(age AS FLOAT)), 2) AS Average_Age,

    ROUND(AVG(CAST(balance AS FLOAT)), 2) AS Average_Balance,

    ROUND(AVG(CAST(campaign AS FLOAT)), 2) AS Average_Campaign_Contacts

FROM dbo.BankMarketing;


-- 3.7.2 – Customer segment analysis by age group

SELECT
    age_group,
    COUNT(*) AS Total_Customers,
    SUM(subscribed) AS Successful_Subscriptions,

    ROUND(
        SUM(subscribed) * 100.0 / COUNT(*), 2
    ) AS Conversion_Rate

FROM dbo.BankMarketing

GROUP BY age_group

ORDER BY Conversion_Rate DESC;


-- 3.7.3 – Subscription analysis by occupation

SELECT
    job AS Occupation,
    COUNT(*) AS Total_Customers,
    SUM(subscribed) AS Successful_Subscriptions,

    ROUND(
        SUM(subscribed) * 100.0 / COUNT(*), 2
    ) AS Conversion_Rate

FROM dbo.BankMarketing

GROUP BY job

ORDER BY Conversion_Rate DESC;


-- 3.7.4 – Campaign contact frequency analysis

SELECT
    campaign_group AS Contact_Frequency,
    COUNT(*) AS Total_Customers,
    SUM(subscribed) AS Successful_Subscriptions,

    ROUND(
        SUM(subscribed) * 100.0 / COUNT(*), 2
    ) AS Conversion_Rate

FROM dbo.BankMarketing

GROUP BY campaign_group

ORDER BY
    CASE campaign_group
        WHEN '1 Contact' THEN 1
        WHEN '2-3 Contacts' THEN 2
        WHEN '4-5 Contacts' THEN 3
        WHEN 'Above 5 Contacts' THEN 4
    END;


-- 3.7.5 – Subscription analysis by education

SELECT
    education AS Education_Level,
    COUNT(*) AS Total_Customers,
    SUM(subscribed) AS Successful_Subscriptions,

    ROUND(
        SUM(subscribed) * 100.0 / COUNT(*), 2
    ) AS Conversion_Rate

FROM dbo.BankMarketing

GROUP BY education

ORDER BY Conversion_Rate DESC;


-- 3.7.6 – Subscription analysis by marital status

SELECT
    marital AS Marital_Status,
    COUNT(*) AS Total_Customers,
    SUM(subscribed) AS Successful_Subscriptions,

    ROUND(
        SUM(subscribed) * 100.0 / COUNT(*), 2
    ) AS Conversion_Rate

FROM dbo.BankMarketing

GROUP BY marital

ORDER BY Conversion_Rate DESC;

-- 3.7.7 – Subscription analysis by previous campaign outcome

SELECT
    poutcome AS Previous_Campaign_Outcome,
    COUNT(*) AS Total_Customers,
    SUM(subscribed) AS Successful_Subscriptions,

    ROUND(
        SUM(subscribed) * 100.0 / COUNT(*), 2
    ) AS Conversion_Rate

FROM dbo.BankMarketing

GROUP BY poutcome

ORDER BY Conversion_Rate DESC;
