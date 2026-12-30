# LOAN-DEFAULT-RISK-DASHBOARD# Loan Default Risk Dashboard

An end-to-end credit risk analytics project built with **Python**, **MySQL**, and **Power BI** to identify high-risk customer segments and flag loan applications that require manual review.

---

## Dashboard Preview

### 1. Risk Overview
![Risk Overview Dashboard](loan1.png)

### 2. Manual Review Queue
![Manual Review Queue Dashboard](loan2.png)

---

## Project Overview

This project analyzes Lending Club loan data (2007–current) to answer two core credit-risk questions:
1. **Which customer segments default the most?**
2. **Which applications should be prioritized for manual review?**

### Key Metrics (From Current Snapshot)
* **Total Loan Amount:** `$14.21M`
* **Overall Default Rate:** `20.70%`
* **Low Risk Loans (`1. Low`):** `805` (`80.5%`)
* **Manual Review Queue (`2. Medium - manual review`):** `175` (`17.5%`)
* **High Risk Loans (`3. High`):** `20` (`2.0%`)
* **Average Risk Score:** `1.41`

---

## Tech Stack

* **Data Cleaning & Preparation:** Python (Pandas, NumPy)
* **Database & Risk Modeling:** MySQL Workbench (`bank` database)
* **Visualization & Reporting:** Power BI Desktop (Power Query, DAX)

---

## End-to-End Workflow

### 1. Python — Data Cleaning
* Loaded and cleaned the raw Lending Club loan dataset.
* Handled missing values, standardized column formats, and prepared fields (`id`, `loan_amnt`, `annual_inc`, `dti`, `fico_range_low`, `emp_length`, `purpose`, `addr_state`, `issue_d`, `term`, `loan_status`) for SQL ingestion.

### 2. MySQL — Risk Logic & Analysis
* Created the `bank` database and built analytical SQL views: **`vw_loan_risk_base`** and **`loan_risk`**.
* **Default Definition:** Flagged loans with `loan_status` as **`Charged Off`** or **`Default`** (`is_default = 1`).
* **Categorical Buckets:**
  * `income_bracket`: `1. Below 40K`, `2. 40K to 70K`, `3. 70K to 100K`, `4. 100K and above`
  * `employment_history`: `1. 0 to 2 years`, `2. 3 to 5 years`, `3. 6 to 9 years`, `4. 10+ years`, `5. Not provided`
* **Risk Scoring & Tiers:**
  * Engineered a custom **`risk_score`** column to rank loan risk.
  * Classified every loan into **`1. Low`**, **`2. Medium - manual review`**, or **`3. High`** (`risk_level`).
* Executed **6 analytical SQL queries** to evaluate default rates across income, employment history, loan purpose, geography, and risk tiers.

### 3. Power BI — Data Modeling, DAX & Visualization
* Imported `loan_risk` into Power Query, validated column quality (`100% Valid`), and set `loan_amnt` to **Fixed Decimal Number** (formatted as USD).
* Created 7 core DAX measures:
  ```DAX
  Total Loans = COUNT(loan_risk[id])
  Total Loan Amount = SUM(loan_risk[loan_amnt])
  Defaulted Loans = SUM(loan_risk[is_default])
  Default Rate % = AVERAGE(loan_risk[is_default])
  Manual Review Loans = CALCULATE(COUNT(loan_risk[id]), loan_risk[risk_level] = "2. Medium - manual review")
  High Risk Loans = CALCULATE(COUNT(loan_risk[id]), loan_risk[risk_level] = "3. High")
  Avg Risk Score = AVERAGE(loan_risk[risk_score])
