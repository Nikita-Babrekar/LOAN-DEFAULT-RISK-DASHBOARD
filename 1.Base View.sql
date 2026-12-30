USE bank;

CREATE OR REPLACE VIEW vw_loan_risk_base AS
SELECT
  l.*,
  CASE
    WHEN l.loan_status IN ('Charged Off', 'Default') THEN 1
    ELSE 0
  END AS is_default,
  CASE
    WHEN l.annual_inc < 40000 THEN '1. Below 40K'
    WHEN l.annual_inc < 70000 THEN '2. 40K to 70K'
    WHEN l.annual_inc < 100000 THEN '3. 70K to 100K'
    ELSE '4. 100K and above'
  END AS income_bracket,
  CASE
    WHEN l.emp_length IS NULL OR TRIM(l.emp_length) IN ('', 'n/a', 'NA') THEN '5. Not provided'
    WHEN l.emp_length IN ('< 1 year', '1 year', '2 years') THEN '1. 0 to 2 years'
    WHEN l.emp_length IN ('3 years', '4 years', '5 years') THEN '2. 3 to 5 years'
    WHEN l.emp_length IN ('6 years', '7 years', '8 years', '9 years') THEN '3. 6 to 9 years'
    ELSE '4. 10+ years'
  END AS employment_history,
  (
    CASE WHEN l.annual_inc < 40000 THEN 2 WHEN l.annual_inc < 70000 THEN 1 ELSE 0 END +
    CASE WHEN l.purpose = 'small_business' THEN 2 ELSE 0 END +
    CASE WHEN l.emp_length IS NULL OR TRIM(l.emp_length) IN ('', 'n/a', 'NA') THEN 2 ELSE 0 END +
    CASE WHEN l.dti >= 30 THEN 2 WHEN l.dti >= 20 THEN 1 ELSE 0 END
  ) AS risk_score
FROM loans AS l
WHERE l.loan_status IN ('Charged Off', 'Default', 'Fully Paid')
  AND l.annual_inc IS NOT NULL
  AND l.annual_inc > 0;