USE bank;

SELECT
  income_bracket,
  COUNT(*) AS total_loans,
  ROUND(AVG(is_default) * 100, 2) AS default_rate_pct
FROM vw_loan_risk_base
GROUP BY income_bracket
ORDER BY income_bracket;