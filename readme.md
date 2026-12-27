Telecom Customer Churn Analysis

Question: Which customers leave, what does it cost, and what can be done?
Tools: Python (Pandas), SQL (SQLite), Power BI

Key findings

1. Contract type and early tenure drive the highest churn: Overall churn is 26.5% (1,869 of 7,043 customers, costing $139,131/month in lost billing), with month-to-month customers churning at 42.7% (vs. 2.8% on two-year contracts) and first-year month-to-month users reaching 51.4%.
2. Fiber optic customers without tech support represent the largest revenue leak: Fiber optic users lacking tech support churn at 49.4% compared to 22.6% for those with support, accounting for $94,900/month in lost billing.
3. Electronic check payments are linked to high turnover: Customers paying by electronic check churn at 45.3% (nearly triple the ~16% rate of automatic payment methods), costing $84,290/month in lost billing.

Recommendations

• Contract upgrades: Test offering a small discount to move first-year, month-to-month customers onto a one-year contract and track whether churn falls.
• Fiber optic onboarding: Test bundling 3 months of free tech support with new fiber optic plans to measure retention impact.
• Auto-pay incentives: Test offering a small one-time bill credit to encourage electronic check users to switch to automatic bank or card payments.

How I did it

• Cleaned 7,043 records in Python and fixed 11 blank values in TotalCharges (all belonging to new customers with tenure = 0)
• Split the data into three relational tables (customers, services, accounts) and wrote SQL queries to segment high-risk groups and quantify lost monthly billing
• Built a one-page Power BI dashboard with interactive filters and KPI cards

Limits

• Sample data with no dates. It shows links, not causes.

Data

Telco Customer Churn, Kaggle:
https://www.kaggle.com/datasets/blastchar/telco-customer-churn