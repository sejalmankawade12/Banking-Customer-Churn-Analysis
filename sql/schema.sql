-- Drop table if re-running
DROP TABLE IF EXISTS customer_churn;

CREATE TABLE customer_churn (
    customer_id          BIGINT PRIMARY KEY,
    credit_score         INT NOT NULL,
    geography            VARCHAR(20) NOT NULL,
    gender               VARCHAR(10) NOT NULL,
    age                  INT NOT NULL,
    tenure               INT NOT NULL,
    balance              NUMERIC(12, 2) NOT NULL,
    num_of_products      INT NOT NULL,
    has_cr_card          SMALLINT NOT NULL,
    is_active_member     SMALLINT NOT NULL,
    estimated_salary     NUMERIC(12, 2) NOT NULL,
    exited               SMALLINT NOT NULL,
    age_group            VARCHAR(25) NOT NULL,
    credit_score_category VARCHAR(25) NOT NULL,
    tenure_group         VARCHAR(25) NOT NULL,
    balance_category     VARCHAR(30) NOT NULL,
    is_zero_balance      SMALLINT NOT NULL,
    salary_quartile      VARCHAR(20) NOT NULL,
    churn_status         VARCHAR(15) NOT NULL,
    activity_status      VARCHAR(15) NOT NULL,
    credit_card_status   VARCHAR(20) NOT NULL
);

-- Load cleaned CSV (update the absolute path to match your local machine)
-- \copy customer_churn FROM '/path/to/Banking-Customer-Churn-Analysis/data/processed/churn_cleaned.csv' DELIMITER ',' CSV HEADER;

-- Quick row-count verification (should return 10000)
SELECT COUNT(*) AS total_rows FROM customer_churn;