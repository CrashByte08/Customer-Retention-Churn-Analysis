-- 1. Total customer count

SELECT
    COUNT(DISTINCT customerid) AS total_customers
FROM telco_customers;

-- 2. Churned vs retained customers

SELECT
    churn,
    COUNT(*) AS customer_count
FROM telco_customers
GROUP BY churn
ORDER BY customer_count DESC;

-- 3. Overall churn rate

SELECT
    COUNT(*) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(
        SUM(churn_flag)::NUMERIC
        / NULLIF(COUNT(*), 0) * 100,
        2
    ) AS churn_rate_percentage
FROM telco_customers;

-- 4. Churn by contract type

SELECT
    contract,
    COUNT(*) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(
        AVG(churn_flag::NUMERIC) * 100,
        2
    ) AS churn_rate_percentage
FROM telco_customers
GROUP BY contract
ORDER BY churn_rate_percentage DESC;

-- 5. Churn by tenure group

SELECT
    tenure_group,
    COUNT(*) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(
        AVG(churn_flag::NUMERIC) * 100,
        2
    ) AS churn_rate_percentage
FROM telco_customers
GROUP BY tenure_group
ORDER BY churn_rate_percentage DESC;

-- 6. Churn by payment method

SELECT
    paymentmethod,
    COUNT(*) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(
        AVG(churn_flag::NUMERIC) * 100,
        2
    ) AS churn_rate_percentage
FROM telco_customers
GROUP BY paymentmethod
ORDER BY churn_rate_percentage DESC;

-- 7. Churn by internet service

SELECT
    internetservice,
    COUNT(*) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(
        AVG(churn_flag::NUMERIC) * 100,
        2
    ) AS churn_rate_percentage
FROM telco_customers
GROUP BY internetservice
ORDER BY churn_rate_percentage DESC;

-- 8. Churn by gender

SELECT
    gender,
    COUNT(*) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(
        AVG(churn_flag::NUMERIC) * 100,
        2
    ) AS churn_rate_percentage
FROM telco_customers
GROUP BY gender
ORDER BY churn_rate_percentage DESC;

-- 9. Average monthly charges by churn status

SELECT
    churn,
    COUNT(*) AS customer_count,
    ROUND(AVG(monthlycharges), 2) AS average_monthly_charges,
    ROUND(AVG(totalcharges), 2) AS average_total_charges
FROM telco_customers
GROUP BY churn;

-- 10. Churn by paperless billing

SELECT
    paperlessbilling,
    COUNT(*) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(
        AVG(churn_flag::NUMERIC) * 100,
        2
    ) AS churn_rate_percentage
FROM telco_customers
GROUP BY paperlessbilling
ORDER BY churn_rate_percentage DESC;
