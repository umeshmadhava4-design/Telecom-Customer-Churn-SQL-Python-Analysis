# Telecom Customer Churn & Revenue Retention Analysis (Python + MySQL)

## Project Overview
End-to-end customer churn and revenue retention analysis on **7,043 telecom customer records** using **Python (Pandas, NumPy)** for data cleaning/feature engineering and **MySQL** for relational business querying.

## Tech Stack
- **Python:** Pandas (`to_numeric`, `fillna`, `drop_duplicates`, `groupby`) & NumPy (`np.where`, `np.percentile`, `np.mean`, `np.median`, `np.std`)
- **Database & SQL:** MySQL (`INNER JOIN`, `GROUP BY`, `HAVING`, `CASE WHEN`, `Subqueries`, `CTEs`)

## Key Business Findings
- **Overall Churn & Revenue Loss:** Identified a **26.54% overall churn rate** (1,869 churned customers).
- **Contract Vulnerability:** `Month-to-month` contracts accounted for a **42.71% churn rate** ($1.93M revenue lost), compared to only **2.83%** on `Two-year` contracts.
- **High-Risk Segmentation (CTE Analysis):** Isolated **856 Critical Risk customers** (month-to-month, tenure ≤ 12 months, monthly charges > $70) exhibiting a **69.04% churn rate** and **$71,120/month** in revenue exposure.

## Business Recommendations
1. Offer targeted **1-year contract upgrade discounts** to Critical Risk month-to-month subscribers within their first 90 days.
2. Incentivize auto-pay enrollment for `Electronic check` users to reduce payment-friction churn.


