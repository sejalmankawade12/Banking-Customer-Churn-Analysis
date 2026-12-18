Data Dictionary

Banking Customer Churn, Segmentation & Retention Analysis

1. Dataset Overview

Attribute	Details
Dataset Name	Churn_Modelling.csv
Domain	BFSI – Retail Banking
Total Records	10,000
Total Columns	14
Data Granularity	One row per customer
Primary Key	CustomerId
Target Variable	Exited
Data Format	CSV
Analysis Type	Descriptive & Diagnostic Analytics

The dataset contains customer-level demographic, financial, geographical, and banking relationship information.

It is used to analyse historical customer attrition, identify high-risk customer segments, evaluate engagement patterns, and quantify customer balance exposure.

⸻

2. Column-Level Data Dictionary

Column Name	Data Type	Category	Description	Analytical Role / Handling Rule
RowNumber	Integer	Identifier	Sequential record index ranging from 1 to 10,000.	Exclude from analytical features; retain only for source-record reference if required.
CustomerId	Integer	Identifier	Unique 8-digit customer identifier.	Primary key for deduplication, record identification, and SQL joins. Exclude from behavioural analysis.
Surname	String	Identifier	Customer’s last name.	Exclude from churn and risk analysis because it has no established analytical relevance.
CreditScore	Integer	Financial	Customer’s credit score.	Analyse its distribution and relationship with churn. Group into CreditScoreTier bands where appropriate.
Geography	String	Demographic	Country associated with the customer: France, Germany, or Spain.	Core geographical segmentation dimension for regional churn comparisons.
Gender	String	Demographic	Customer’s gender: Male or Female.	Use for demographic segmentation and comparative churn analysis.
Age	Integer	Demographic	Customer’s age in years.	Group into AgeGroup bands for lifecycle and churn analysis.
Tenure	Integer	Relationship	Number of years the customer has been associated with the bank (0–10).	Group into TenureGroup bands and analyse relationship duration against churn.
Balance	Float	Financial	Customer’s account deposit balance.	Separate zero-balance customers from positive-balance customers. Create BalanceCategory tiers for segmentation.
NumOfProducts	Integer	Relationship	Number of banking products held by the customer (1–4).	Key relationship-depth dimension. Analyse product count against churn and customer engagement.
HasCrCard	Binary (0/1)	Relationship	Indicates whether the customer holds a bank-issued credit card. 1 = Yes, 0 = No.	Use as a secondary banking relationship indicator for segmentation.
IsActiveMember	Binary (0/1)	Relationship	Indicates whether the customer is classified as an active member. 1 = Active, 0 = Inactive.	Primary engagement indicator. Compare churn rates across activity categories.
EstimatedSalary	Float	Financial	Customer’s estimated annual salary.	Analyse salary distribution and group into SalaryTier quartiles where useful. Do not interpret as bank revenue.
Exited	Binary (0/1)	Outcome	Indicates whether the customer has exited the bank. 1 = Churned, 0 = Retained.	Primary outcome variable for churn rate, retention rate, and segment-level aggregations.

⸻

3. Column Classification

The 14 dataset columns are classified into the following categories.

Category	Columns	Purpose
Identifier	RowNumber, CustomerId, Surname	Record identification and customer reference.
Demographic	Geography, Gender, Age	Customer demographic segmentation.
Financial	CreditScore, Balance, EstimatedSalary	Financial characteristic analysis.
Relationship	Tenure, NumOfProducts, HasCrCard, IsActiveMember	Banking relationship and engagement analysis.
Outcome	Exited	Customer churn and retention measurement.

⸻

4. Derived Analytical Variables

The following variables may be created during data preprocessing and exploratory data analysis. They are not original columns in the raw dataset.

Derived Variable	Source Column	Description	Analytical Purpose
AgeGroup	Age	Categorizes customers into age bands.	Compare churn across customer lifecycle stages.
TenureGroup	Tenure	Groups customers according to relationship duration.	Analyse retention patterns by banking relationship length.
CreditScoreTier	CreditScore	Categorizes customers into credit score bands.	Compare churn across credit score categories.
BalanceCategory	Balance	Separates zero-balance and positive-balance customers, with optional balance tiers.	Analyse balance distribution and churn exposure.
SalaryTier	EstimatedSalary	Groups customers into salary quartiles.	Compare churn across estimated salary segments.
ActivityStatus	IsActiveMember	Converts binary activity values into Active and Inactive labels.	Improve engagement analysis and dashboard readability.
CreditCardStatus	HasCrCard	Converts binary credit card values into Yes and No labels.	Compare churn by credit card ownership.
ChurnStatus	Exited	Converts binary outcome values into Churned and Retained labels.	Simplify visualization and reporting.

Suggested Age Groups

Age Group	Age Range
18–29	18 to 29
30–39	30 to 39
40–49	40 to 49
50–59	50 to 59
60+	60 and above

Suggested Tenure Groups

Tenure Group	Years
0–2 Years	0 to 2
3–5 Years	3 to 5
6–8 Years	6 to 8
9–10 Years	9 to 10

Suggested Balance Categories

Balance Category	Condition
Zero Balance	Balance = 0
Low Balance	Positive balance below 50,000
Medium Balance	50,000 to below 100,000
High Balance	100,000 to below 150,000
Very High Balance	150,000 and above

Note: These are proposed analytical bands. Maintain consistent boundaries across Python, PostgreSQL, and Tableau.

⸻

5. Data Validation & Quality Rules

The following checks should be performed before beginning the analysis.

Column	Validation Rule
RowNumber	Check uniqueness and sequential record numbering.
CustomerId	Check uniqueness and non-null values.
Surname	Check for null or invalid string values.
CreditScore	Validate numerical values and identify unexpected ranges.
Geography	Expected categories: France, Germany, Spain.
Gender	Expected categories: Male, Female.
Age	Validate positive and reasonable age values.
Tenure	Expected range: 0–10 years.
Balance	Validate non-negative numerical values.
NumOfProducts	Expected values: 1, 2, 3, 4.
HasCrCard	Expected values: 0, 1.
IsActiveMember	Expected values: 0, 1.
EstimatedSalary	Validate non-negative numerical values.
Exited	Expected values: 0, 1.

General Data Quality Checks

1. Identify missing or null values.
2. Check duplicate customer identifiers.
3. Validate categorical variable consistency.
4. Examine numerical variable distributions.
5. Identify unexpected or invalid values.
6. Confirm that the target variable contains only valid binary values.
7. Reconcile record counts before and after preprocessing.

⸻

6. Analytical Handling Guidelines

To maintain consistency across the project, the following rules will be applied:

Identifier Handling

* RowNumber, CustomerId, and Surname will not be used as analytical features.
* CustomerId will be retained for record identification and database operations.

Demographic Analysis

* Geography, Gender, and derived AgeGroup will support customer segmentation.

Financial Analysis

* Balance, CreditScore, and EstimatedSalary will be examined independently.
* Zero-balance customers will be analysed separately.
* Customer balance exposure will be calculated for churned customers.

Relationship & Engagement Analysis

* Tenure, NumOfProducts, HasCrCard, and IsActiveMember will be used to investigate banking relationship patterns.

Outcome Analysis

* Exited will serve as the primary outcome variable.
* All churn and retention metrics will be calculated using consistent customer-level denominators.

⸻

7. Important Analytical Limitations

* The dataset represents a static historical customer snapshot.
* No customer transaction history or monthly churn timestamps are available.
* Estimated salary does not represent actual bank revenue.
* Account balance exposure does not represent realized financial loss.
* Observed associations do not establish causality.
* Derived category boundaries are analytical choices and should be documented consistently.

⸻

8. Conclusion

This Data Dictionary establishes a standardized reference for all 14 columns in the Bank Customer Churn Modelling dataset.

It defines the meaning, classification, analytical purpose, and preprocessing requirements of each variable.

The document serves as a reference for data cleaning, exploratory data analysis, PostgreSQL queries, customer segmentation, and Tableau dashboard development.

Document Status: Defined
Dataset: Churn_Modelling.csv
Project: Banking Customer Churn, Segmentation & Retention Analysis