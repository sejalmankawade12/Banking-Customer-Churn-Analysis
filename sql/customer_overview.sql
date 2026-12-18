-- Q1: Total customers, retained, churned, and overall churn/retention rate
SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN exited = 0 THEN 1 ELSE 0 END) AS retained_customers,
    SUM(exited) AS churned_customers,
    ROUND(100.0 * SUM(exited) / COUNT(*), 2) AS churn_rate_pct,
    ROUND(100.0 * (COUNT(*) - SUM(exited)) / COUNT(*), 2) AS retention_rate_pct
FROM customer_churn;

-- Q2: Overall demographic and financial averages
SELECT
    ROUND(AVG(age), 2) AS avg_age,
    ROUND(AVG(tenure), 2) AS avg_tenure_years,
    ROUND(AVG(credit_score), 2) AS avg_credit_score,
    ROUND(AVG(balance), 2) AS avg_balance,
    ROUND(PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY balance)::NUMERIC, 2) AS median_balance,
    ROUND(AVG(estimated_salary), 2) AS avg_estimated_salary,
    ROUND(AVG(num_of_products), 2) AS avg_products_per_customer
FROM customer_churn;

-- Q3: Customer distribution across geographies
SELECT
    geography,
    COUNT(*) AS customer_count,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS pct_of_base
FROM customer_churn
GROUP BY geography
ORDER BY customer_count DESC;

-- Q4: Active vs. Inactive customer split
SELECT
    activity_status,
    COUNT(*) AS customer_count,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS share_pct
FROM customer_churn
GROUP BY activity_status;

-- Q5: Zero-balance vs. positive-balance customer share by geography
SELECT
    geography,
    COUNT(*) AS total_customers,
    SUM(is_zero_balance) AS zero_balance_customers,
    ROUND(100.0 * SUM(is_zero_balance) / COUNT(*), 2) AS zero_balance_pct
FROM customer_churn
GROUP BY geography
ORDER BY zero_balance_pct DESC;