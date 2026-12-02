-- 1. Customer revenue associated with churn

SELECT
    churn,
    COUNT(*) AS customer_count,
    ROUND(SUM(monthlycharges), 2) AS monthly_charges_total,
    ROUND(AVG(monthlycharges), 2) AS average_monthly_charges
FROM telco_customers
GROUP BY churn;

-- 2. Churn by contract and tenure group

SELECT
    contract,
    tenure_group,
    COUNT(*) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(
        AVG(churn_flag::NUMERIC) * 100,
        2
    ) AS churn_rate_percentage
FROM telco_customers
GROUP BY contract, tenure_group
ORDER BY churn_rate_percentage DESC;

-- 3. Churn by online security

SELECT
    onlinesecurity,
    COUNT(*) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(
        AVG(churn_flag::NUMERIC) * 100,
        2
    ) AS churn_rate_percentage
FROM telco_customers
GROUP BY onlinesecurity
ORDER BY churn_rate_percentage DESC;

-- 4. Churn by technical support

SELECT
    techsupport,
    COUNT(*) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(
        AVG(churn_flag::NUMERIC) * 100,
        2
    ) AS churn_rate_percentage
FROM telco_customers
GROUP BY techsupport
ORDER BY churn_rate_percentage DESC;

-- 5. Customer segmentation by monthly charges

SELECT
    CASE
        WHEN monthlycharges < 35 THEN 'Low Charges'
        WHEN monthlycharges < 70 THEN 'Medium Charges'
        ELSE 'High Charges'
    END AS charge_band,
    COUNT(*) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(
        AVG(churn_flag::NUMERIC) * 100,
        2
    ) AS churn_rate_percentage
FROM telco_customers
GROUP BY charge_band
ORDER BY churn_rate_percentage DESC;

-- 6. Top 10 customers by monthly charges

SELECT
    customerid,
    contract,
    tenure,
    monthlycharges,
    churn
FROM telco_customers
ORDER BY monthlycharges DESC
LIMIT 10;

-- 7. Rank contract types by churn rate

WITH contract_summary AS (
    SELECT
        contract,
        COUNT(*) AS total_customers,
        ROUND(
            AVG(churn_flag::NUMERIC) * 100,
            2
        ) AS churn_rate
    FROM telco_customers
    GROUP BY contract
)
SELECT
    contract,
    total_customers,
    churn_rate,
    RANK() OVER (
        ORDER BY churn_rate DESC
    ) AS churn_rank
FROM contract_summary;

-- 8. Compare churn rates across service combinations

SELECT
    internetservice,
    onlinesecurity,
    techsupport,
    COUNT(*) AS total_customers,
    ROUND(
        AVG(churn_flag::NUMERIC) * 100,
        2
    ) AS churn_rate_percentage
FROM telco_customers
GROUP BY
    internetservice,
    onlinesecurity,
    techsupport
HAVING COUNT(*) >= 30
ORDER BY churn_rate_percentage DESC;

-- 9. Identify priority retention segments

SELECT
    contract,
    tenure_group,
    paymentmethod,
    COUNT(*) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(
        AVG(churn_flag::NUMERIC) * 100,
        2
    ) AS churn_rate_percentage,
    ROUND(AVG(monthlycharges), 2) AS average_monthly_charges
FROM telco_customers
GROUP BY
    contract,
    tenure_group,
    paymentmethod
HAVING COUNT(*) >= 30
ORDER BY
    churn_rate_percentage DESC,
    total_customers DESC;

-- 10. Overall customer retention KPIs

SELECT
    COUNT(*) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    COUNT(*) - SUM(churn_flag) AS retained_customers,
    ROUND(
        AVG(churn_flag::NUMERIC) * 100,
        2
    ) AS churn_rate_percentage,
    ROUND(
        (1 - AVG(churn_flag::NUMERIC)) * 100,
        2
    ) AS retention_rate_percentage,
    ROUND(AVG(tenure), 2) AS average_tenure,
    ROUND(AVG(monthlycharges), 2) AS average_monthly_charges
FROM telco_customers;
