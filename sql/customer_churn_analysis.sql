-- ============================================================
-- PROJECT: CUSTOMER CHURN & BUSINESS ANALYTICS
-- DATABASE: customer_churn_db
-- TABLE: telco_customers
--
-- OBJECTIVE:
-- Analyse customer churn, identify high-risk customer
-- segments, and generate insights to support retention.
--
-- DATASET:
-- IBM Telco Customer Churn Dataset
--
-- SQL CONCEPTS:
-- SELECT, WHERE, GROUP BY, ORDER BY, CASE WHEN,
-- Aggregate Functions, CTEs, HAVING, Subqueries,
-- Window Functions, RANK()
-- ============================================================
USE customer_churn_db;
-- ============================================================
-- 1. OVERALL CUSTOMER CHURN
-- ============================================================
-- Objective:
-- Calculate total customers, churned customers,
-- retained customers, and the overall churn rate.
--
-- Expected:
-- Total Customers: 7032
-- Churned Customers: 1869
-- Retained Customers: 5163
-- Churn Rate: 26.58%
-- ============================================================
SELECT COUNT(*) AS total_customers,
  SUM(
    CASE
      WHEN TRIM(Churn) = 'Yes' THEN 1
      ELSE 0
    END
  ) AS churned_customers,
  SUM(
    CASE
      WHEN TRIM(Churn) = 'No' THEN 1
      ELSE 0
    END
  ) AS retained_customers,
  ROUND(
    SUM(
      CASE
        WHEN TRIM(Churn) = 'Yes' THEN 1
        ELSE 0
      END
    ) * 100.0 / COUNT(*),
    2
  ) AS churn_rate
FROM telco_customers;
-- ============================================================
-- 2. CUSTOMER CHURN BY CONTRACT TYPE
-- ============================================================
-- Objective:
-- Compare churn rates across different contract types.
--
-- SQL Concepts:
-- CTE, GROUP BY, CASE WHEN, SUM, ROUND
-- ============================================================
WITH contract_summary AS (
  SELECT Contract,
    COUNT(*) AS total_customers,
    SUM(
      CASE
        WHEN TRIM(Churn) = 'Yes' THEN 1
        ELSE 0
      END
    ) AS churned_customers
  FROM telco_customers
  GROUP BY Contract
)
SELECT Contract,
  total_customers,
  churned_customers,
  ROUND(
    churned_customers * 100.0 / total_customers,
    2
  ) AS churn_rate
FROM contract_summary
ORDER BY churn_rate DESC;
-- ============================================================
-- 3. CUSTOMER CHURN BY PAYMENT METHOD
-- ============================================================
-- Objective:
-- Identify payment methods associated with higher churn.
-- ============================================================
WITH payment_summary AS (
  SELECT PaymentMethod,
    COUNT(*) AS total_customers,
    SUM(
      CASE
        WHEN TRIM(Churn) = 'Yes' THEN 1
        ELSE 0
      END
    ) AS churned_customers
  FROM telco_customers
  GROUP BY PaymentMethod
)
SELECT PaymentMethod,
  total_customers,
  churned_customers,
  ROUND(
    churned_customers * 100.0 / total_customers,
    2
  ) AS churn_rate
FROM payment_summary
ORDER BY churn_rate DESC;
-- ============================================================
-- 4. CUSTOMER CHURN BY INTERNET SERVICE
-- ============================================================
-- Objective:
-- Compare churn across internet service categories.
-- ============================================================
WITH internet_summary AS (
  SELECT InternetService,
    COUNT(*) AS total_customers,
    SUM(
      CASE
        WHEN TRIM(Churn) = 'Yes' THEN 1
        ELSE 0
      END
    ) AS churned_customers
  FROM telco_customers
  GROUP BY InternetService
)
SELECT InternetService,
  total_customers,
  churned_customers,
  ROUND(
    churned_customers * 100.0 / total_customers,
    2
  ) AS churn_rate
FROM internet_summary
ORDER BY churn_rate DESC;
-- ============================================================
-- 5. CUSTOMER CHURN BY TENURE GROUP
-- ============================================================
-- Objective:
-- Analyse how customer tenure relates to churn.
--
-- Tenure Categories:
-- 0-12 Months
-- 13-24 Months
-- 25-48 Months
-- 49-60 Months
-- 61-72 Months
-- ============================================================
WITH tenure_groups AS (
  SELECT CASE
      WHEN tenure <= 12 THEN '0-12 Months'
      WHEN tenure <= 24 THEN '13-24 Months'
      WHEN tenure <= 48 THEN '25-48 Months'
      WHEN tenure <= 60 THEN '49-60 Months'
      ELSE '61-72 Months'
    END AS tenure_group,
    Churn
  FROM telco_customers
),
tenure_summary AS (
  SELECT tenure_group,
    COUNT(*) AS total_customers,
    SUM(
      CASE
        WHEN TRIM(Churn) = 'Yes' THEN 1
        ELSE 0
      END
    ) AS churned_customers
  FROM tenure_groups
  GROUP BY tenure_group
)
SELECT tenure_group,
  total_customers,
  churned_customers,
  ROUND(
    churned_customers * 100.0 / total_customers,
    2
  ) AS churn_rate
FROM tenure_summary
ORDER BY CASE
    tenure_group
    WHEN '0-12 Months' THEN 1
    WHEN '13-24 Months' THEN 2
    WHEN '25-48 Months' THEN 3
    WHEN '49-60 Months' THEN 4
    WHEN '61-72 Months' THEN 5
  END;
-- ============================================================
-- 6. CUSTOMER CHURN BY MONTHLY CHARGES
-- ============================================================
-- Objective:
-- Analyse churn across monthly charge categories.
--
-- Charge Categories:
-- Low:       <= 35
-- Medium:    > 35 and <= 70
-- High:      > 70 and <= 100
-- Very High: > 100
-- ============================================================
WITH charge_groups AS (
  SELECT CASE
      WHEN MonthlyCharges <= 35 THEN 'Low'
      WHEN MonthlyCharges <= 70 THEN 'Medium'
      WHEN MonthlyCharges <= 100 THEN 'High'
      ELSE 'Very High'
    END AS charge_category,
    Churn
  FROM telco_customers
),
charge_summary AS (
  SELECT charge_category,
    COUNT(*) AS total_customers,
    SUM(
      CASE
        WHEN TRIM(Churn) = 'Yes' THEN 1
        ELSE 0
      END
    ) AS churned_customers
  FROM charge_groups
  GROUP BY charge_category
)
SELECT charge_category,
  total_customers,
  churned_customers,
  ROUND(
    churned_customers * 100.0 / total_customers,
    2
  ) AS churn_rate
FROM charge_summary
ORDER BY CASE
    charge_category
    WHEN 'Low' THEN 1
    WHEN 'Medium' THEN 2
    WHEN 'High' THEN 3
    WHEN 'Very High' THEN 4
  END;
-- ============================================================
-- 7. CUSTOMER CHURN BY SENIOR CITIZEN STATUS
-- ============================================================
-- Objective:
-- Compare churn between senior and non-senior customers.
--
-- SeniorCitizen:
-- 1 = Senior Citizen
-- 0 = Non-Senior Citizen
-- ============================================================
WITH senior_summary AS (
  SELECT CASE
      WHEN SeniorCitizen = 1 THEN 'Senior Citizen'
      ELSE 'Non-Senior Citizen'
    END AS customer_category,
    COUNT(*) AS total_customers,
    SUM(
      CASE
        WHEN TRIM(Churn) = 'Yes' THEN 1
        ELSE 0
      END
    ) AS churned_customers
  FROM telco_customers
  GROUP BY customer_category
)
SELECT customer_category,
  total_customers,
  churned_customers,
  ROUND(
    churned_customers * 100.0 / total_customers,
    2
  ) AS churn_rate
FROM senior_summary
ORDER BY churn_rate DESC;
-- ============================================================
-- 8. COMBINED CUSTOMER SEGMENTATION ANALYSIS
-- ============================================================
-- Objective:
-- Analyse churn using two customer attributes together:
-- Contract Type and Internet Service.
--
-- This helps identify more specific high-risk segments.
-- ============================================================
WITH segment_summary AS (
  SELECT Contract,
    InternetService,
    COUNT(*) AS total_customers,
    SUM(
      CASE
        WHEN TRIM(Churn) = 'Yes' THEN 1
        ELSE 0
      END
    ) AS churned_customers
  FROM telco_customers
  GROUP BY Contract,
    InternetService
)
SELECT Contract,
  InternetService,
  total_customers,
  churned_customers,
  ROUND(
    churned_customers * 100.0 / total_customers,
    2
  ) AS churn_rate
FROM segment_summary
ORDER BY churn_rate DESC;
-- ============================================================
-- 9. ADVANCED SQL ANALYSIS
-- ============================================================
-- ------------------------------------------------------------
-- 9.1 HAVING: CONTRACTS WITH MORE THAN 100 CHURNED CUSTOMERS
-- ------------------------------------------------------------
-- HAVING filters grouped results after aggregation.
-- This query identifies contract types with high churn volume.
-- ------------------------------------------------------------
SELECT Contract,
  SUM(
    CASE
      WHEN TRIM(Churn) = 'Yes' THEN 1
      ELSE 0
    END
  ) AS churned_customers
FROM telco_customers
GROUP BY Contract
HAVING SUM(
    CASE
      WHEN TRIM(Churn) = 'Yes' THEN 1
      ELSE 0
    END
  ) > 100
ORDER BY churned_customers DESC;
-- ------------------------------------------------------------
-- 9.2 SUBQUERY: CUSTOMERS ABOVE AVERAGE MONTHLY CHARGES
-- ------------------------------------------------------------
-- The inner query calculates the overall average charge.
-- The outer query finds customers paying more than average.
-- ------------------------------------------------------------
SELECT customerID,
  MonthlyCharges,
  Contract
FROM telco_customers
WHERE MonthlyCharges > (
    SELECT AVG(MonthlyCharges)
    FROM telco_customers
  )
ORDER BY MonthlyCharges DESC
LIMIT 10;
-- ------------------------------------------------------------
-- 9.3 WINDOW FUNCTION: CUSTOMER COUNT BY CONTRACT
-- ------------------------------------------------------------
-- PARTITION BY creates a separate calculation group
-- for each contract type.
--
-- Unlike GROUP BY, the window function preserves
-- individual customer rows.
-- ------------------------------------------------------------
SELECT customerID,
  Contract,
  Churn,
  COUNT(*) OVER(PARTITION BY Contract) AS contract_customer_count
FROM telco_customers
ORDER BY Contract
LIMIT 15;
-- ------------------------------------------------------------
-- 9.4 RANK(): RANK CONTRACT TYPES BY CHURN RATE
-- ------------------------------------------------------------
-- RANK() assigns a ranking based on churn rate.
-- DESC places the highest churn rate at rank 1.
-- ------------------------------------------------------------
WITH contract_summary AS (
  SELECT Contract,
    COUNT(*) AS total_customers,
    SUM(
      CASE
        WHEN TRIM(Churn) = 'Yes' THEN 1
        ELSE 0
      END
    ) AS churned_customers
  FROM telco_customers
  GROUP BY Contract
),
contract_rates AS (
  SELECT Contract,
    total_customers,
    churned_customers,
    ROUND(
      churned_customers * 100.0 / total_customers,
      2
    ) AS churn_rate
  FROM contract_summary
)
SELECT Contract,
  total_customers,
  churned_customers,
  churn_rate,
  RANK() OVER(
    ORDER BY churn_rate DESC
  ) AS churn_rank
FROM contract_rates;
-- ============================================================
-- END OF CUSTOMER CHURN SQL ANALYSIS
-- ============================================================