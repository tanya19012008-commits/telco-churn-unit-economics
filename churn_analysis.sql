CREATE USER 'churn_user'@'127.0.0.1' IDENTIFIED BY 'tanya1realme?';
GRANT ALL PRIVILEGES ON churn_analysis.* TO 'churn_user'@'127.0.0.1';
FLUSH PRIVILEGES;
-- 1.Select the database
CREATE DATABASE IF NOT EXISTS churn_analysis;
USE churn_analysis;

-- 2.Verify data load
SELECT * FROM telco_churn LIMIT 10;

-- 3.Convert telco_churn from TEXT to DECIMAL
ALTER TABLE telco_churn
MODIFY COLUMN TotalCharges DECIMAL(10, 2);

-- 4.Overall Baseline KPI Query (Total Customers, Churn Rate, Monthly Revenue Lost)
SELECT 
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate_pct,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN MonthlyCharges ELSE 0 END), 2) AS monthly_revenue_lost
FROM telco_churn;

-- 5.Churn & Revenue at Risk by Contract Type
SELECT 
    Contract,
    COUNT(*) AS total_customers,
    ROUND(AVG(MonthlyCharges), 2) AS arpu,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate_pct,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN MonthlyCharges ELSE 0 END), 2) AS monthly_revenue_lost
FROM telco_churn
GROUP BY Contract
ORDER BY churn_rate_pct DESC;

-- 6.Tenure Cohort Analysis (Grouping customers into lifecycle stages)
SELECT 
    CASE 
        WHEN tenure <= 12 THEN '0-1 Year (New)'
        WHEN tenure <= 24 THEN '1-2 Years'
        WHEN tenure <= 48 THEN '2-4 Years'
        ELSE '4+ Years (Loyal)'
    END AS tenure_cohort,
    COUNT(*) AS customers,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM telco_churn
GROUP BY tenure_cohort
ORDER BY churn_rate_pct DESC;