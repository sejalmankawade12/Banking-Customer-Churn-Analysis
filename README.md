🏦 Banking Customer Churn, Segmentation & Retention Analysis

End-to-End Data Analytics | BFSI | Python | PostgreSQL | Tableau Public

An end-to-end banking analytics project investigating customer attrition across 10,000 retail banking customers to identify churn patterns, evaluate customer behaviour, quantify financial exposure, and develop data-driven retention strategies.

Using Python, PostgreSQL, and Tableau Public, this project transforms raw customer data into actionable business intelligence through exploratory data analysis, SQL-based segmentation, and an interactive four-page dashboard.

Key Result: Identified a 20.37% overall customer churn rate, representing 2,037 exited customers and approximately $185.59M in customer balances at risk.

⸻

📊 Project at a Glance

Project Attribute	Details
Domain	Banking, Financial Services & Insurance (BFSI)
Project Type	End-to-End Data Analytics & Business Intelligence
Business Problem	Customer Churn & Retention
Dataset	Bank Customer Churn Modelling
Dataset Size	10,000 customer records
Data Analysis	Python, Pandas, NumPy
Database	PostgreSQL
Visualization	Tableau Public
Documentation	Markdown
Version Control	Git & GitHub

🔗 Project Resources

* 📊 Explore Interactive Tableau Dashboard
* 💻 GitHub Repository
* 📈 Tableau Public Profile

⸻

1. Business Problem

Customer attrition is a significant challenge for retail banks. Losing existing customers affects deposit balances, customer lifetime value, and long-term profitability while increasing the cost of acquiring replacement customers.

Banks need to understand not only how many customers leave but also:

* Which customer segments demonstrate the highest churn?
* What behavioural and demographic characteristics are associated with attrition?
* How does product ownership influence customer retention?
* Are inactive customers more likely to leave?
* Which geographical segments contribute most to financial exposure?
* Which customers should retention teams prioritize?

Business Objective

The objective of this project is to analyse historical banking customer data, identify high-risk customer segments, quantify the financial exposure associated with churn, and translate analytical findings into practical retention strategies.

⸻

2. Dataset Overview

Dataset: Bank Customer Churn Modelling

Total Records: 10,000 customers

The dataset contains customer demographic, financial, geographical, and behavioural information.

Key attributes include:

Category	Variables
Customer Information	Customer ID, Surname, Gender, Age
Geography	Geography
Financial Information	Credit Score, Balance, Estimated Salary
Banking Relationship	Tenure, Number of Products, Credit Card
Customer Engagement	Active Membership
Target Variable	Exited

The target variable Exited indicates whether a customer has left the bank.

* 0 – Customer retained
* 1 – Customer churned

The dataset was examined for missing values, duplicates, data types, distributions, and inconsistencies before performing the analysis.

⸻

3. Analytical Methodology

The project follows a structured end-to-end data analytics workflow.

Phase 1: Data Understanding

* Examined dataset dimensions and structure.
* Identified numerical and categorical variables.
* Analysed data types and statistical distributions.
* Examined the target variable distribution.
* Evaluated data quality and completeness.

Phase 2: Data Cleaning & Preprocessing

* Checked for missing values and duplicate records.
* Validated data types and categorical variables.
* Identified potential inconsistencies.
* Prepared the dataset for exploratory analysis.
* Exported the cleaned dataset for PostgreSQL analysis.

Phase 3: Exploratory Data Analysis (EDA)

Performed univariate and bivariate analysis to investigate customer churn patterns.

Key analytical dimensions:

* Geography-wise churn.
* Age-group churn.
* Gender-wise churn.
* Active versus inactive customers.
* Product ownership and churn.
* Credit score and tenure.
* Customer balance distribution.
* Geography × Activity segmentation.

Phase 4: SQL-Based Business Analysis

Used PostgreSQL to perform structured business analysis through:

* Aggregate functions.
* GROUP BY and HAVING.
* Common Table Expressions (CTEs).
* CASE statements.
* Conditional aggregations.
* Window functions.
* Customer segmentation.
* Risk and balance exposure analysis.

Phase 5: Dashboard Development

Developed a four-page interactive Tableau Public dashboard to communicate findings through KPIs, comparative visualizations, segmentation charts, and retention opportunities.

Phase 6: Business Recommendations

Translated analytical findings into targeted retention strategies, prioritization frameworks, and potential financial impact estimates.

⸻

4. Key Business Findings

The analysis identified several important patterns across the customer base.

Overall Customer Churn

Metric	Result
Total Customers	10,000
Retained Customers	7,963
Churned Customers	2,037
Overall Churn Rate	20.37%
Total Balance at Risk	$185.59M

Approximately one in five customers has exited the bank, highlighting the need for targeted retention initiatives.

Geography Analysis

Geography	Churn Rate	Balance at Risk
Germany	32.44%	$97.97M
France	16.15%	—
Spain	16.67%	—

Germany represents the most significant geographical churn hotspot, with a churn rate almost twice that of France and Spain.

Customer Activity Analysis

Customer Segment	Churn Rate
Inactive Members	26.85%
Active Members	14.27%
Germany × Inactive	41.08%

Inactive customers demonstrate considerably higher attrition, with the Germany × Inactive segment representing a particularly high-risk group.

Age Group Analysis

Age Group	Churn Rate
18–29	7.56%
30–39	10.88%
40–49	30.79%
50–59	56.04%

Churn increases substantially among customers aged 40–59, indicating an important opportunity for age-specific retention strategies.

Gender Analysis

Gender	Churn Rate
Female	25.07%
Male	16.46%

Female customers demonstrate a higher observed churn rate than male customers.

Product Ownership Analysis

Number of Products	Churn Rate
1 Product	27.71%
2 Products	7.58%
3 Products	82.71%
4 Products	100.00%

The analysis reveals a non-linear relationship between product ownership and churn.

Customers holding three or four products demonstrate exceptionally high observed churn rates. These segments warrant further investigation into product suitability, pricing, and customer experience.

Customer Balance Analysis

Customer Category	Average Balance
Churned Customers	$91,109
Retained Customers	$72,745

Customers who exited had higher average balances than retained customers, highlighting the financial significance of customer attrition.

Variables With Relatively Weak Standalone Relationships

Variable	Observed Churn Rate Range
Tenure	18.87%–21.30%
Credit Score	18.62%–22.02%

Tenure and credit score show comparatively limited variation in observed churn rates across the analysed categories.

Important: These are descriptive relationships, not proof of causation or statistical evidence that a variable has no predictive value.

⸻

5. Interactive Tableau Dashboard

The project includes a four-page Tableau Public dashboard designed to provide an interactive view of customer behaviour, churn patterns, and retention opportunities.

Dashboard 1: Customer Overview

Provides a high-level overview of the banking customer base.

Key Components:

* Total customer count.
* Retained versus churned customers.
* Customer distribution by geography.
* Age-group distribution.
* Activity status.
* Tenure distribution.

Dashboard 2: Churn Behaviour Analysis

Examines how churn varies across demographic, geographical, and financial characteristics.

Key Components:

* Geography-wise churn rate.
* Age-group churn analysis.
* Gender-wise churn comparison.
* Balance category analysis.
* Credit score analysis.
* Tenure-based churn comparison.
* 20.37% overall churn benchmark.

Dashboard 3: Engagement & Segmentation

Investigates the relationship between customer engagement, product ownership, and attrition.

Key Components:

* Product volume versus churn rate.
* Geography × Activity heatmap.
* Average balance comparison.
* Customer engagement segmentation.
* High-risk customer categories.

Dashboard 4: Retention Opportunity & Action Plan

Converts analytical findings into actionable business opportunities.

Key Components:

* Balance at risk by geography.
* High-risk customer segments.
* Product ownership risk analysis.
* Retention priorities.
* Recommended business actions.

🔗 View the Live Dashboard

Open Banking Customer Churn Analysis – Tableau Public

⸻

6. Strategic Retention Recommendations

Based on the analytical findings, the following retention strategies are proposed.

1. Germany Customer Reactivation Campaign

Problem: Germany has a 32.44% churn rate, increasing to 41.08% among inactive customers.

Recommended Actions:

* Prioritize inactive German customers.
* Focus outreach on customers aged 40–59.
* Introduce personalized Relationship Manager engagement.
* Evaluate targeted fee-waiver and loyalty incentives.
* Implement inactivity-based customer alerts.

2. Product Portfolio & Customer Experience Audit

Problem: Customers holding three or four products demonstrate exceptionally high churn rates.

Recommended Actions:

* Investigate product combinations associated with high attrition.
* Review pricing structures and product-related friction.
* Examine whether multiple products create unnecessary complexity.
* Evaluate customer satisfaction across product categories.
* Avoid assuming that increasing product ownership automatically improves retention.

3. Mid-Career & Pre-Retirement Retention Strategy

Problem: Customers aged 40–59 demonstrate significantly higher churn.

Recommended Actions:

* Introduce personalized wealth-management and advisory offerings.
* Identify customers showing declining engagement.
* Develop age-relevant banking and financial services.
* Introduce proactive retention communication.
* Monitor changes in account activity and customer balances.

4. Early Warning & Customer Monitoring System

Problem: Inactive customers have a significantly higher churn rate.

Recommended Actions:

* Track customer inactivity.
* Develop periodic customer engagement reports.
* Flag high-risk customer segments.
* Monitor changes in balances and product usage.
* Establish a customer retention monitoring framework.

Estimated Financial Opportunity

A conservative scenario estimates that reducing churn among German customers by 15%–20% could protect approximately $14.7M–$19.6M in customer balances.

This represents an illustrative scenario based on the identified balance exposure, not a guaranteed financial outcome.

⸻

7. Project Structure

Banking-Customer-Churn-Analysis/
│
├── dashboards/
│   ├── 01_customer_overview.png
│   ├── 02_churn_behaviour.png
│   ├── 03_engagement_segmentation.png
│   └── 04_retention_opportunity.png
│
├── data/
│   ├── raw/
│   └── processed/
│
├── images/
│   ├── 01_churn_geography.png
│   ├── 02_churn_gender.png
│   ├── 03_churn_age_group.png
│   ├── 04_churn_activity.png
│   ├── 05_churn_products.png
│   ├── 06_churn_balance.png
│   ├── 07_positive_balance_kde.png
│   └── 08_heatmap_geo_activity.png
│
├── notebooks/
│   ├── 01_Data_Understanding.ipynb
│   ├── 02_Data_Cleaning.ipynb
│   └── 03_Customer_Churn_EDA.ipynb
│
├── reports/
│   ├── Business_Requirement_Document.md
│   ├── Data_Dictionary.md
│   └── retention_strategy_report.md
│
├── sql/
│   ├── schema.sql
│   ├── customer_overview.sql
│   ├── churn_analysis.sql
│   └── customer_segmentation.sql
│
├── README.md
└── requirements.txt

⸻

8. Technology Stack

Technology	Application
Python	Data analysis and preprocessing
Pandas	Data manipulation and cleaning
NumPy	Numerical operations
Matplotlib	Data visualization
Seaborn	Statistical visualization
Jupyter Notebook	Exploratory analysis
PostgreSQL	Database management and SQL analysis
Tableau Public	Interactive dashboards
Git	Version control
GitHub	Project documentation and portfolio

⸻

9. Skills Demonstrated

Through this project, I applied and strengthened the following skills:

Data Analytics

* Data cleaning and preprocessing.
* Exploratory Data Analysis.
* Univariate and bivariate analysis.
* Customer segmentation.
* KPI development.
* Business problem-solving.

SQL & Database Management

* PostgreSQL.
* Complex analytical queries.
* CTEs and window functions.
* Conditional aggregations.
* Customer-level segmentation.

Business Intelligence

* Tableau dashboard development.
* KPI visualization.
* Comparative analysis.
* Interactive data storytelling.
* Business recommendations.

Business & Domain Knowledge

* Retail banking operations.
* Customer churn analysis.
* Customer retention.
* Financial exposure analysis.
* Data-driven decision-making.

⸻

10. How to Run the Project Locally

Prerequisites

* Python 3.10+
* PostgreSQL
* Jupyter Notebook
* Tableau Public Desktop

Step 1: Clone the Repository

git clone https://github.com/sejalmankawade12/Banking-Customer-Churn-Analysis.git
cd Banking-Customer-Churn-Analysis

Step 2: Create a Virtual Environment

python -m venv venv
source venv/bin/activate

Step 3: Install Dependencies

pip install -r requirements.txt

Step 4: Execute Jupyter Notebooks

Run the notebooks in the following order:

1. 01_Data_Understanding.ipynb
2. 02_Data_Cleaning.ipynb
3. 03_Customer_Churn_EDA.ipynb

Step 5: Set Up PostgreSQL

1. Create a PostgreSQL database.
2. Execute sql/schema.sql.
3. Import the cleaned dataset from data/processed/.
4. Execute the SQL analysis scripts.

Step 6: Explore the Dashboard

Open the published Tableau dashboard:

Banking Customer Churn Analysis – Tableau Public

⸻

11. Key Takeaways

This project demonstrates how raw banking customer data can be transformed into meaningful business intelligence.

The analysis highlights:

* The importance of geographical and demographic segmentation in understanding customer attrition.
* The relationship between customer engagement and retention.
* The financial exposure associated with losing high-balance customers.
* The importance of identifying unusual product ownership patterns.
* How SQL and visualization tools can support business decision-making.

Rather than simply reporting a churn percentage, this project focuses on identifying where attrition is concentrated, understanding the associated business risks, and proposing actionable retention strategies.

⸻

👩‍💻 About the Project Author

Sejal Mahesh Mankawade

B.Tech – Instrumentation & Control Engineering
Vishwakarma Institute of Technology, Pune

Interested in Data Analytics, Business Intelligence, and Data-Driven Decision Making.

Connect With Me

* 🐙 GitHub: sejalmankawade12
* 📊 Tableau Public: View My Dashboards

⸻

⭐ If you found this project interesting, consider giving the repository a star!