USE bank;

SELECT
  employment_history,
  COUNT(*) AS total_loans,
  ROUND(AVG(is_default) * 100, 2) AS default_rate_pct
FROM vw_loan_risk_base
GROUP BY employment_history
ORDER BY employment_history;