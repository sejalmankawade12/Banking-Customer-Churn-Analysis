-- Q6: Churn rate and churn contribution by geography
SELECT
    geography,
    COUNT(*) AS total_customers,
    SUM(exited) AS churned_customers,
    ROUND(100.0 * SUM(exited) / COUNT(*), 2) AS churn_rate_pct,
    ROUND(100.0 * SUM(exited) / SUM(SUM(exited)) OVER (), 2) AS share_of_total_churn_pct
FROM customer_churn
GROUP BY geography
ORDER BY churn_rate_pct DESC;

-- Q7: Churn rate by gender
SELECT
    gender,
    COUNT(*) AS total_customers,
    SUM(exited) AS churned_customers,
    ROUND(100.0 * SUM(exited) / COUNT(*), 2) AS churn_rate_pct
FROM customer_churn
GROUP BY gender
ORDER BY churn_rate_pct DESC;

-- Q8: Churn rate by age group
SELECT
    age_group,
    COUNT(*) AS total_customers,
    SUM(exited) AS churned_customers,
    ROUND(100.0 * SUM(exited) / COUNT(*), 2) AS churn_rate_pct,
    ROUND(100.0 * SUM(exited) / SUM(SUM(exited)) OVER (), 2) AS churn_contribution_pct
FROM customer_churn
GROUP BY age_group
ORDER BY age_group;

-- Q9: Churn rate by number of products owned (highlights the 3-4 product spike)
SELECT
    num_of_products,
    COUNT(*) AS total_customers,
    SUM(exited) AS churned_customers,
    ROUND(100.0 * SUM(exited) / COUNT(*), 2) AS churn_rate_pct
FROM customer_churn
GROUP BY num_of_products
ORDER BY num_of_products;

-- Q10: Churn rate by active membership status
SELECT
    activity_status,
    COUNT(*) AS total_customers,
    SUM(exited) AS churned_customers,
    ROUND(100.0 * SUM(exited) / COUNT(*), 2) AS churn_rate_pct
FROM customer_churn
GROUP BY activity_status
ORDER BY churn_rate_pct DESC;

-- Q11: Churn rate by credit card ownership
SELECT
    credit_card_status,
    COUNT(*) AS total_customers,
    SUM(exited) AS churned_customers,
    ROUND(100.0 * SUM(exited) / COUNT(*), 2) AS churn_rate_pct
FROM customer_churn
GROUP BY credit_card_status;

-- Q12: Churn rate by balance category (separating Zero Balance)
SELECT
    balance_category,
    COUNT(*) AS total_customers,
    SUM(exited) AS churned_customers,
    ROUND(100.0 * SUM(exited) / COUNT(*), 2) AS churn_rate_pct
FROM customer_churn
GROUP BY balance_category
ORDER BY churn_rate_pct DESC;

-- Q13: Retained vs. Churned financial profile comparison
SELECT
    churn_status,
    COUNT(*) AS customers,
    ROUND(AVG(age), 1) AS avg_age,
    ROUND(AVG(credit_score), 1) AS avg_credit_score,
    ROUND(AVG(balance), 2) AS avg_balance,
    ROUND(PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY balance)::NUMERIC, 2) AS median_balance,
    ROUND(AVG(estimated_salary), 2) AS avg_salary,
    ROUND(AVG(tenure), 2) AS avg_tenure
FROM customer_churn
GROUP BY churn_status;

-- Q14: Churn rate by tenure group
SELECT
    tenure_group,
    COUNT(*) AS total_customers,
    SUM(exited) AS churned_customers,
    ROUND(100.0 * SUM(exited) / COUNT(*), 2) AS churn_rate_pct
FROM customer_churn
GROUP BY tenure_group
ORDER BY tenure_group;

-- Q15: Churn rate by credit score category
SELECT
    credit_score_category,
    COUNT(*) AS total_customers,
    SUM(exited) AS churned_customers,
    ROUND(100.0 * SUM(exited) / COUNT(*), 2) AS churn_rate_pct
FROM customer_churn
GROUP BY credit_score_category
ORDER BY churn_rate_pct DESC;