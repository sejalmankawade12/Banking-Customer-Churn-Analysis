Business Requirement Document (BRD)

Banking Customer Churn, Segmentation & Retention Analysis

Project Domain: BFSI – Retail Banking
Project Type: Customer Analytics & Business Intelligence
Dataset: Churn_Modelling.csv
Dataset Size: 10,000 customer records
Primary Tools: Python, PostgreSQL, Tableau Public
Analysis Type: Descriptive & Diagnostic Analytics

⸻

1. Executive Summary & Project Objective

This project analyses historical customer-level retail banking data (Churn_Modelling.csv) to quantify customer attrition, identify high-risk demographic and behavioural segments, evaluate product ownership and engagement patterns, and develop data-driven customer retention recommendations.

The primary objective is to transform raw customer data into actionable business intelligence that helps banking management understand customer attrition patterns, identify vulnerable customer segments, and prioritize retention initiatives.

The project follows an end-to-end analytics approach involving data understanding, data cleaning, exploratory data analysis, SQL-based business analysis, dashboard development, and strategic recommendations.

Analytical Scope: This project is strictly focused on Customer Analytics and Business Intelligence, covering descriptive and diagnostic analytics. It does not include predictive churn modelling, machine learning classification, or individual-level churn probability estimation.

⸻

2. Business Problem Statement

Retail banks invest significant resources in customer acquisition, onboarding, and relationship management. However, without structured customer attrition analysis, management may struggle to identify patterns associated with customer exits and recognize segments requiring retention attention.

The absence of systematic churn analysis creates several business challenges:

1. Demographic & Geographic Risk Identification: Management lacks visibility into which demographic and geographical customer segments demonstrate disproportionately high attrition.
2. Customer Engagement Analysis: The relationship between customer activity, banking engagement, product ownership, and retention is not clearly understood.
3. Financial Exposure Identification: High-balance customers may be exiting without adequate identification of the associated balance exposure.
4. Product Relationship Analysis: Management needs to understand whether the number of banking products held by customers is associated with higher or lower attrition.
5. Retention Prioritization: Without segment-level insights, retention teams may struggle to prioritize customer groups that warrant further investigation and targeted engagement.

Business Goal

Identify where customer attrition is concentrated, understand the characteristics of high-risk segments, quantify associated customer balance exposure, and recommend practical retention strategies.

⸻

3. Core KPIs & Metric Definitions

The following KPIs establish the measurement framework for the project.

Metric	Formula / Calculation Logic	Business Interpretation
Total Customers	COUNT(DISTINCT CustomerId)	Total unique banking customers analysed.
Churned Customers	SUM(Exited)	Number of customers who exited the bank.
Retained Customers	COUNT(CustomerId) - SUM(Exited)	Number of customers who remained with the bank.
Churn Rate (%)	(SUM(Exited) / COUNT(CustomerId)) × 100	Percentage of customers who exited.
Retention Rate (%)	((COUNT(CustomerId) - SUM(Exited)) / COUNT(CustomerId)) × 100	Percentage of customers retained.
Churn Contribution (%)	(Segment Churned Customers / Total Churned Customers) × 100	Share of total bank attrition contributed by a particular segment.
Active Member Rate (%)	(SUM(IsActiveMember) / COUNT(CustomerId)) × 100	Proportion of customers classified as active members.
Average Products per Customer	AVG(NumOfProducts)	Average number of banking products held per customer.
Zero-Balance Share (%)	(COUNT of customers with Balance = 0 / Total Customers) × 100	Proportion of customers maintaining accounts with zero balance.
Average Customer Balance	AVG(Balance)	Average account balance across the analysed customer population.
Balance at Risk	SUM(Balance) for customers where Exited = 1	Total customer account balance associated with customers who exited.

Metric Calculation Standards:

* All churn and retention rates must use the relevant segment’s total customer count as the denominator.
* Churn contribution must use total churned customers across the entire dataset as its denominator.
* Segment-level KPIs must be calculated using consistent filters across Python, PostgreSQL, and Tableau.
* Zero-balance and positive-balance customers must be analysed separately.
* Balance at Risk represents historical customer account balances associated with exited customers, not bank revenue or realized financial losses.

⸻

4. Analytical Hypotheses

The following hypotheses will be investigated during exploratory data analysis and SQL-based segmentation.

These hypotheses are analytical assumptions to be tested against the dataset, not predetermined conclusions.

H1: Customer Engagement

Hypothesis: Inactive members (IsActiveMember = 0) exhibit a higher churn rate than active members (IsActiveMember = 1).

Analysis Approach:

* Calculate churn rates for active and inactive customers.
* Compare customer counts and churn contribution.
* Investigate engagement patterns across geographical segments.

Expected Business Insight: Determine whether customer inactivity is associated with higher attrition and identify segments requiring re-engagement.

H2: Geographical Variation

Hypothesis: Customer churn rates differ across France, Germany, and Spain.

Analysis Approach:

* Calculate geography-wise churn rates.
* Compare churn contribution by geography.
* Examine balance exposure across geographical segments.
* Investigate geographical differences in customer engagement.

Expected Business Insight: Identify geographical regions that require focused retention analysis.

H3: Age and Customer Lifecycle

Hypothesis: Middle-aged and older customers (particularly ages 40–60) demonstrate higher churn rates than younger customers (ages 18–30).

Analysis Approach:

* Create meaningful age groups.
* Calculate age-wise customer distribution and churn rates.
* Compare churn contribution across age categories.
* Examine interactions between age, geography, and activity.

Expected Business Insight: Identify age groups with higher attrition and evaluate opportunities for lifecycle-specific retention strategies.

H4: Product Ownership and Relationship Depth

Hypothesis: Customer churn follows a non-linear relationship with the number of banking products held.

Specifically, churn may decrease when moving from one to two products and increase sharply among customers holding three or four products.

Analysis Approach:

* Calculate churn rates for each product category.
* Compare customer distribution and churn contribution.
* Examine product ownership across active and inactive members.
* Investigate whether high product counts represent unusual customer segments.

Expected Business Insight: Understand the relationship between product ownership and retention while identifying unusual patterns that warrant further investigation.

H5: Zero-Balance Account Behaviour

Hypothesis: Customers maintaining zero-balance accounts represent a structurally distinct segment and may demonstrate different churn patterns from customers with positive balances.

Analysis Approach:

* Separate zero-balance and positive-balance customers.
* Calculate churn rates for both categories.
* Compare demographic and behavioural characteristics.
* Examine the distribution of churned customer balances.

Expected Business Insight: Determine whether zero-balance customers require a separate analytical and retention approach.

⸻

5. Scope Boundaries & Dataset Limitations

To maintain analytical accuracy and avoid unsupported business conclusions, the project follows clearly defined scope boundaries.

5.1 Analytical Scope

Included:

* Customer-level descriptive analytics.
* Exploratory Data Analysis.
* Demographic and geographical segmentation.
* Customer engagement analysis.
* Product ownership analysis.
* Customer balance analysis.
* SQL-based business analysis.
* Interactive Tableau dashboards.
* Data-driven retention recommendations.

Excluded:

* Predictive churn modelling.
* Machine learning classification.
* Individual customer churn probability estimation.
* Real-time churn monitoring.
* Causal inference.
* Customer lifetime value modelling.
* Bank profitability analysis.

5.2 Correlation Does Not Establish Causation

The analysis identifies historical relationships and differences between customer segments.

However, observed associations do not establish that a particular demographic, financial, or behavioural characteristic directly causes a customer to leave the bank.

5.3 No Profitability or Customer Lifetime Value Claims

The dataset does not contain sufficient information to calculate actual customer profitability or lifetime value.

Specifically, it lacks:

* Interest income.
* Fee and commission revenue.
* Customer servicing costs.
* Transaction histories.
* Acquisition and onboarding costs.

Therefore, Balance and EstimatedSalary will be treated strictly as customer financial indicators.

Balance at Risk represents the aggregate historical account balance of exited customers. It must not be interpreted as lost revenue, realized financial loss, or profit at risk.

5.4 No Time-Series Churn Analysis

The dataset does not provide monthly churn dates, account closure dates, or transaction-level historical records.

Consequently:

* Churn trends over time cannot be established.
* Customer inactivity duration cannot be reliably calculated.
* Seasonal attrition patterns cannot be investigated.
* Customer lifecycle progression cannot be reconstructed.

The analysis therefore represents a static historical snapshot.

5.5 Dataset Representativeness

The analysis is based on the available 10,000 customer records.

The findings describe patterns within this dataset and should not automatically be generalized to every retail banking institution or customer population.

⸻

6. Stakeholders & Business Questions

Primary Stakeholders

Stakeholder	Information Requirement
Banking Management	Overall churn performance and customer retention position.
Customer Relationship Managers	Identification of high-risk customer segments.
Customer Retention Teams	Customer engagement and retention opportunities.
Product Management Teams	Relationship between product ownership and churn.
Business Intelligence Analysts	Consistent KPIs, segmentation, and dashboard reporting.

Key Business Questions

The project aims to answer the following questions:

1. What percentage of the bank’s customers have exited?
2. Which geographical region contributes the highest churn?
3. Which age groups demonstrate the highest attrition?
4. Are inactive customers more likely to leave?
5. How does the number of banking products relate to churn?
6. Do zero-balance customers demonstrate different churn behaviour?
7. How much customer balance is associated with exited customers?
8. Which customer segments should be prioritized for retention initiatives?

⸻

7. Analytical Deliverables

The project will produce the following deliverables:

Deliverable	Description
Data Understanding Notebook	Dataset structure, attributes, distributions, and quality assessment.
Data Cleaning Notebook	Data validation, preprocessing, and cleaned dataset generation.
EDA Notebook	Demographic, financial, geographical, and behavioural churn analysis.
PostgreSQL Database	Structured customer dataset for SQL-based analysis.
SQL Analysis Scripts	Customer overview, churn analysis, and segmentation queries.
Tableau Dashboard	Four interactive dashboard pages covering customer overview, churn behaviour, engagement, and retention opportunities.
Business Requirement Document	Defined business objectives, KPIs, hypotheses, and analytical scope.
Data Dictionary	Description of dataset attributes and their business meanings.
Retention Strategy Report	Analytical findings, recommendations, and proposed retention initiatives.

⸻

8. Project Success Criteria

The project will be considered analytically complete when the following conditions are satisfied:

1. All 10,000 customer records have been examined and validated.
2. Data quality checks have been completed and documented.
3. Core churn and retention KPIs have been calculated.
4. All five analytical hypotheses have been investigated.
5. Customer segmentation has been completed using Python and PostgreSQL.
6. Analytical findings have been represented through meaningful visualizations.
7. A four-page interactive Tableau dashboard has been developed.
8. Key metrics reconcile consistently across Python, PostgreSQL, and Tableau.
9. Business recommendations are supported by observed analytical findings.
10. Dataset limitations and analytical assumptions are clearly documented.

⸻

9. Expected Business Outcome

The expected outcome is a structured customer analytics solution that enables banking stakeholders to:

* Understand the bank’s customer attrition position.
* Identify demographic and behavioural segments with elevated churn.
* Evaluate customer engagement and product ownership patterns.
* Quantify historical customer balance exposure.
* Prioritize customer groups for retention investigation.
* Support data-driven customer relationship management decisions.

The final deliverable will bridge the gap between raw banking data and actionable business intelligence.

⸻

Document Status: Business Requirements Defined
Project Classification: Descriptive & Diagnostic Analytics
Primary Domain: BFSI – Retail Banking