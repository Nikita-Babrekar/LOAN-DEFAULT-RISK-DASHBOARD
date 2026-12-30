USE bank;

CREATE OR REPLACE VIEW loan_risk AS
SELECT
  b.*,
  CASE
    WHEN b.risk_score >= 5 THEN '3. High'
    WHEN b.risk_score >= 3 THEN '2. Medium - manual review'
    ELSE '1. Low'
  END AS risk_level
FROM vw_loan_risk_base AS b;

SELECT
  risk_level,
  COUNT(*) AS total_loans,
  ROUND(AVG(is_default) * 100, 2) AS default_rate_pct
FROM loan_risk
GROUP BY risk_level
ORDER BY risk_level;