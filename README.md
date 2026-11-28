# Telecom Customer Churn, Predictive ML & GenAI Retention Analysis

## Project Overview
End-to-end customer churn and revenue retention pipeline on **7,043 telecom customer records** combining **Python (Pandas, NumPy)**, **MySQL**, **Scikit-Learn Machine Learning**, and **Google Gemini LLM API** for automated executive strategy reporting.

## Tech Stack
- **Data Cleaning & Statistics (Python):** Pandas (`to_numeric`, `fillna`, `drop_duplicates`, `groupby`) & NumPy (`np.where`, `np.percentile`, `np.mean`, `np.median`, `np.std`)
- **Relational Database (MySQL):** Normalized `customers` & `billing` tables queried using `INNER JOIN`, `GROUP BY`, `HAVING`, `CASE WHEN`, `Subqueries`, and `CTEs`
- **Predictive Modeling (Scikit-Learn):** Random Forest Classifier (`79.49% Accuracy`, `0.84 ROC-AUC`) for churn probability scoring and feature importance
- **Generative AI Reporting (Google Gemini API):** Automated LLM pipeline generating executive retention strategies from live analytics metrics

## Key Business Findings
- **Overall Churn & Revenue Loss:** Identified a **26.54% overall churn rate** (1,869 churned customers).
- **Contract Vulnerability:** `Month-to-month` contracts accounted for a **42.71% churn rate** ($1.93M revenue lost), compared to only **2.83%** on `Two-year` contracts.
- **High-Risk SQL Segmentation (CTE):** Isolated **856 Critical Risk customers** (month-to-month, tenure ≤ 12 months, monthly charges > $70) with a **69.04% churn rate** and **$71,120/month** in revenue exposure.
- **Top Predictive Churn Drivers (ML):** `Tenure` (24.68%), `TotalCharges` (16.23%), and `Fiber Optic Internet` (16.06%) emerged as the strongest predictors of customer churn.

## Business Recommendations
1. Launch targeted **1-year contract upgrade incentives** for Critical Risk month-to-month subscribers within their first 90 days.
2. Deploy automated retention outreach for active customers flagged with **>80% predicted churn probability** by the Random Forest model.
3. Incentivize auto-pay enrollment for `Electronic check` users to reduce payment-friction churn.
