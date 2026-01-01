-- Customer Churn Analysis - SQL Queries
-- These queries are for analyzing churn patterns using SQLite

-- NOTE: To use these queries, first load the cleaned CSV into SQLite:
--
--   import pandas as pd
--   import sqlite3
--   df = pd.read_csv('data/processed/telco_churn_cleaned.csv')
--   conn = sqlite3.connect('data/processed/churn.db')
--   df.to_sql('customers', conn, if_exists='replace', index=False)

-- ===============================================
-- 1. Basic churn stats
-- ===============================================

-- overall churn rate
SELECT 
    COUNT(*) as total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) as churned,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) as churn_rate
FROM customers;

-- ===============================================
-- 2. Churn by contract type
-- ===============================================

SELECT 
    Contract,
    COUNT(*) as customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) as churned,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) as churn_rate
FROM customers
GROUP BY Contract
ORDER BY churn_rate DESC;

-- ===============================================
-- 3. Churn by payment method
-- ===============================================

SELECT 
    PaymentMethod,
    COUNT(*) as customers,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) as churn_rate
FROM customers
GROUP BY PaymentMethod
ORDER BY churn_rate DESC;

-- ===============================================
-- 4. Churn by tenure group
-- ===============================================

SELECT 
    TenureGroup,
    COUNT(*) as customers,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) as churn_rate
FROM customers
GROUP BY TenureGroup
ORDER BY churn_rate DESC;

-- ===============================================
-- 5. High risk segments (combining factors)
-- ===============================================

-- month-to-month + fiber optic - these are the riskiest customers
SELECT 
    Contract,
    InternetService,
    COUNT(*) as customers,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) as churn_rate
FROM customers
GROUP BY Contract, InternetService
HAVING COUNT(*) > 100
ORDER BY churn_rate DESC
LIMIT 5;

-- ===============================================
-- 6. Revenue impact
-- ===============================================

-- how much monthly revenue we're losing to churn
SELECT 
    Churn,
    COUNT(*) as customers,
    ROUND(AVG(MonthlyCharges), 2) as avg_monthly,
    ROUND(SUM(MonthlyCharges), 2) as total_monthly
FROM customers
GROUP BY Churn;

-- ===============================================
-- 7. Senior citizens analysis
-- ===============================================

SELECT 
    SeniorCitizen,
    COUNT(*) as customers,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) as churn_rate
FROM customers
GROUP BY SeniorCitizen;
