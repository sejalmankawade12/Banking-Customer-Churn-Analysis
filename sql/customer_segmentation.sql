-- Q16: Rank geographies by churn rate using RANK()
SELECT
    geography,
    COUNT(*) AS total_customers,
    SUM(exited) AS churned_customers,
    ROUND(100.0 * SUM(exited) / COUNT(*), 2) AS churn_rate_pct,
    RANK() OVER (ORDER BY 1.0 * SUM(exited) / COUNT(*) DESC) AS churn_rank
FROM customer_churn
GROUP BY geography;

-- Q17: Cross-segment analysis — Geography x Activity Status
SELECT
    geography,
    activity_status,
    COUNT(*) AS total_customers,
    SUM(exited) AS churned_customers,
    ROUND(100.0 * SUM(exited) / COUNT(*), 2) AS churn_rate_pct
FROM customer_churn
GROUP BY geography, activity_status
ORDER BY churn_rate_pct DESC;

-- Q18: Segments with above-average churn rate (CTE + HAVING)
WITH bank_avg AS (
    SELECT 1.0 * SUM(exited) / COUNT(*) AS avg_churn_rate
    FROM customer_churn
)
SELECT
    geography,
    age_group,
    COUNT(*) AS total_customers,
    SUM(exited) AS churned_customers,
    ROUND(100.0 * SUM(exited) / COUNT(*), 2) AS churn_rate_pct
FROM customer_churn, bank_avg
GROUP BY geography, age_group, bank_avg.avg_churn_rate
HAVING (1.0 * SUM(exited) / COUNT(*)) > bank_avg.avg_churn_rate
ORDER BY churn_rate_pct DESC;

-- Q19: High-balance (>= 100k) inactive customers at risk
SELECT
    geography,
    COUNT(*) AS high_bal_inactive_customers,
    SUM(exited) AS churned_customers,
    ROUND(100.0 * SUM(exited) / COUNT(*), 2) AS churn_rate_pct,
    ROUND(SUM(balance), 2) AS total_deposit_balance,
    ROUND(SUM(CASE WHEN exited = 1 THEN balance ELSE 0 END), 2) AS churned_deposit_balance
FROM customer_churn
WHERE balance >= 100000 AND is_active_member = 0
GROUP BY geography
ORDER BY churned_deposit_balance DESC;

-- Q20: Rule-based customer priority tiers (CASE segmentation)
WITH segmented AS (
    SELECT
        customer_id,
        balance,
        exited,
        CASE
            WHEN balance >= 100000 AND is_active_member = 0 THEN 'Tier 1: High-Balance Inactive'
            WHEN num_of_products >= 3 THEN 'Tier 2: Multi-Product Alert (3-4)'
            WHEN age BETWEEN 40 AND 59 AND is_active_member = 0 THEN 'Tier 3: Mid-Life Inactive'
            WHEN balance >= 100000 AND is_active_member = 1 THEN 'Tier 4: High-Balance Active'
            ELSE 'Tier 5: Standard Retail'
        END AS priority_segment
    FROM customer_churn
)
SELECT
    priority_segment,
    COUNT(*) AS total_customers,
    SUM(exited) AS churned_customers,
    ROUND(100.0 * SUM(exited) / COUNT(*), 2) AS churn_rate_pct,
    ROUND(100.0 * SUM(exited) / SUM(SUM(exited)) OVER (), 2) AS pct_of_total_churn,
    ROUND(SUM(CASE WHEN exited = 1 THEN balance ELSE 0 END), 2) AS balance_exited
FROM segmented
GROUP BY priority_segment
ORDER BY churn_rate_pct DESC;

-- Q21: Top 5 highest-churn (Geography x Gender x AgeGroup) micro-segments
SELECT
    geography,
    gender,
    age_group,
    COUNT(*) AS customers,
    SUM(exited) AS churned,
    ROUND(100.0 * SUM(exited) / COUNT(*), 2) AS churn_rate_pct
FROM customer_churn
GROUP BY geography, gender, age_group
HAVING COUNT(*) >= 50
ORDER BY churn_rate_pct DESC
LIMIT 5;

-- Q22: Deposit balance at risk by product count
SELECT
    num_of_products,
    COUNT(*) AS customers,
    ROUND(SUM(balance), 2) AS total_balance,
    ROUND(SUM(CASE WHEN exited = 1 THEN balance ELSE 0 END), 2) AS exited_balance,
    ROUND(100.0 * SUM(CASE WHEN exited = 1 THEN balance ELSE 0 END) / NULLIF(SUM(balance), 0), 2) AS pct_balance_lost
FROM customer_churn
GROUP BY num_of_products
ORDER BY num_of_products;

-- Q23: Age group inactivity rate (identifying disengagement cohorts)
SELECT
    age_group,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN is_active_member = 0 THEN 1 ELSE 0 END) AS inactive_customers,
    ROUND(100.0 * SUM(CASE WHEN is_active_member = 0 THEN 1 ELSE 0 END) / COUNT(*), 2) AS inactivity_rate_pct
FROM customer_churn
GROUP BY age_group
ORDER BY inactivity_rate_pct DESC;

-- Q24: Salary quartile vs. churn rate (confirming salary is not a churn driver)
SELECT
    salary_quartile,
    COUNT(*) AS total_customers,
    SUM(exited) AS churned_customers,
    ROUND(100.0 * SUM(exited) / COUNT(*), 2) AS churn_rate_pct
FROM customer_churn
GROUP BY salary_quartile
ORDER BY salary_quartile;

-- Q25: Cumulative churn contribution by age group (Running Total Window Function)
WITH age_churn AS (
    SELECT
        age_group,
        SUM(exited) AS churned_customers
    FROM customer_churn
    GROUP BY age_group
)
SELECT
    age_group,
    churned_customers,
    ROUND(100.0 * churned_customers / SUM(churned_customers) OVER (), 2) AS churn_share_pct,
    ROUND(100.0 * SUM(churned_customers) OVER (ORDER BY churned_customers DESC) / SUM(churned_customers) OVER (), 2) AS cumulative_churn_pct
FROM age_churn
ORDER BY churned_customers DESC;