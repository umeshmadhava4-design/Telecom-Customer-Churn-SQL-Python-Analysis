USE telco_churn_db;

-- Q1: Overall Business KPIs (Total Customers, Churned Customers, Churn Rate %, Revenue Lost)
SELECT 
    COUNT(customerID) AS total_customers,
    SUM(Churn_Flag) AS churned_customers,
    ROUND(AVG(Churn_Flag) * 100, 2) AS churn_rate_pct,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN TotalCharges ELSE 0 END), 2) AS total_revenue_lost
FROM billing;

-- Q2: Churn Rate & Revenue Loss by Contract Type (GROUP BY + CASE WHEN)
SELECT 
    Contract,
    COUNT(customerID) AS total_customers,
    SUM(Churn_Flag) AS churned_customers,
    ROUND(AVG(Churn_Flag) * 100, 2) AS churn_rate_pct,
    ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charge,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN TotalCharges ELSE 0 END), 2) AS revenue_lost
FROM billing
GROUP BY Contract
ORDER BY churn_rate_pct DESC;

-- Q3: Customer Tenure Group vs. Churn Rate (INNER JOIN between customers & billing)
SELECT 
    c.Tenure_Group,
    COUNT(c.customerID) AS total_customers,
    SUM(b.Churn_Flag) AS churned_customers,
    ROUND(AVG(b.Churn_Flag) * 100, 2) AS churn_rate_pct,
    ROUND(AVG(b.MonthlyCharges), 2) AS avg_monthly_bill
FROM customers c
INNER JOIN billing b ON c.customerID = b.customerID
GROUP BY c.Tenure_Group
ORDER BY churn_rate_pct DESC;

-- Q4: High-Risk Payment Methods (GROUP BY + HAVING > 25% Churn Rate)
SELECT 
    PaymentMethod,
    COUNT(customerID) AS total_customers,
    SUM(Churn_Flag) AS churned_customers,
    ROUND(AVG(Churn_Flag) * 100, 2) AS churn_rate_pct
FROM billing
GROUP BY PaymentMethod
HAVING churn_rate_pct > 25.00
ORDER BY churn_rate_pct DESC;

-- Q5: Senior Citizen & Contract Risk Segmentation (INNER JOIN + Multi-Column GROUP BY)
SELECT 
    c.SeniorCitizen,
    b.Contract,
    COUNT(c.customerID) AS total_customers,
    ROUND(AVG(b.Churn_Flag) * 100, 2) AS churn_rate_pct
FROM customers c
INNER JOIN billing b ON c.customerID = b.customerID
GROUP BY c.SeniorCitizen, b.Contract
ORDER BY c.SeniorCitizen DESC, churn_rate_pct DESC;

-- Q6: High-Value Churned Customers Paying Above Average Monthly Charge (SUBQUERY + INNER JOIN)
SELECT 
    c.customerID,
    c.Tenure_Group,
    b.Contract,
    b.MonthlyCharges,
    b.TotalCharges
FROM customers c
INNER JOIN billing b ON c.customerID = b.customerID
WHERE b.Churn = 'Yes'
  AND b.MonthlyCharges > (SELECT AVG(MonthlyCharges) FROM billing)
ORDER BY b.MonthlyCharges DESC
LIMIT 15;

-- Q7: Customer Risk Buckets & Revenue at Risk (CTE + CASE WHEN)
WITH CustomerRiskCTE AS (
    SELECT 
        c.customerID,
        c.tenure,
        b.Contract,
        b.MonthlyCharges,
        b.Churn,
        CASE 
            WHEN b.Contract = 'Month-to-month' AND c.tenure <= 12 AND b.MonthlyCharges > 70 THEN 'Critical Risk'
            WHEN b.Contract = 'Month-to-month' OR c.tenure <= 12 THEN 'Moderate Risk'
            ELSE 'Low Risk'
        END AS Risk_Segment
    FROM customers c
    INNER JOIN billing b ON c.customerID = b.customerID
)
SELECT 
    Risk_Segment,
    COUNT(customerID) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS actual_churned,
    ROUND(AVG(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100, 2) AS churn_rate_pct,
    ROUND(SUM(MonthlyCharges), 2) AS monthly_revenue_exposure
FROM CustomerRiskCTE
GROUP BY Risk_Segment
ORDER BY churn_rate_pct DESC;
